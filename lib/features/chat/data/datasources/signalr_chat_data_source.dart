import 'dart:async';

import 'package:denta/features/chat/domain/entities/chat_realtime_event.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:denta/features/chat/domain/entities/presence_status.dart';
import 'package:injectable/injectable.dart';
import 'package:signalr_netcore/signalr_client.dart';

import '../models/chat_message_model.dart';
import 'chat_realtime_data_source.dart';

/// The real connection to the backend's SignalR hub. Not registered in the DI
/// yet (see `MockChatRealtimeDataSource`).
///
/// ASSUMED hub contract, change it only here:
/// - hub url: `{baseUrl}/hubs/chat`
/// - client to server: `JoinCase(caseId)`, `SendMessage(message)` which
///   returns `{ "id" }`, `MarkSeen(caseId)`
/// - server to client: `ReceiveMessage(message)`,
///   `MessagesStatusChanged({ "clientIds": [], "status": "delivered" | "seen" })`,
///   `PresenceChanged({ "status": "online" | "offline" })`,
///   `UserTyping({ "isTyping": bool })`
class SignalRChatDataSource implements ChatRealtimeDataSource {
  SignalRChatDataSource(@Named('BaseUrl') this._baseUrl);

  final String _baseUrl;
  static const _retryAfter = Duration(seconds: 5);

  HubConnection? _connection;
  StreamController<ChatRealtimeEvent>? _controller;
  Timer? _retryTimer;

  @override
  Stream<ChatRealtimeEvent> events(String caseId) {
    late final StreamController<ChatRealtimeEvent> controller;
    controller = StreamController<ChatRealtimeEvent>(
      onListen: () => _open(caseId),
      onCancel: _close,
    );
    _controller = controller;
    return controller.stream;
  }

  void _open(String caseId) {
    final connection = HubConnectionBuilder()
        .withUrl(
          '$_baseUrl/hubs/chat',
          options: HttpConnectionOptions(
            // TODO: return the user's access token once there is a source
            // for it (the token interceptor is still commented out).
            accessTokenFactory: () async => '',
          ),
        )
        .withAutomaticReconnect()
        .build();
    _connection = connection;

    connection.on('ReceiveMessage', (args) {
      final json = _firstMap(args);
      if (json == null) return;
      _add(ChatMessageReceived(ChatMessageModel.fromJson(json).toEntity()));
    });
    connection.on('MessagesStatusChanged', (args) {
      final json = _firstMap(args);
      if (json == null) return;
      _add(
        ChatStatusChanged(
          clientIds: [
            for (final id in (json['clientIds'] as List? ?? const []))
              id.toString(),
          ],
          status: MessageStatus.fromName(json['status'] as String?),
        ),
      );
    });
    connection.on('PresenceChanged', (args) {
      final json = _firstMap(args);
      if (json == null) return;
      _add(
        ChatPresenceChanged(
          json['status'] == 'online'
              ? PresenceStatus.online
              : PresenceStatus.offline,
        ),
      );
    });
    connection.on('UserTyping', (args) {
      final json = _firstMap(args);
      if (json == null) return;
      _add(ChatTypingChanged(json['isTyping'] == true));
    });

    connection.onreconnecting(
      ({error}) => _add(const ChatConnectionChanged(false)),
    );
    connection.onreconnected(({connectionId}) async {
      await _join(caseId);
      _add(const ChatConnectionChanged(true));
    });
    // Automatic reconnect gave up: keep trying every few seconds.
    connection.onclose(({error}) {
      _add(const ChatConnectionChanged(false));
      if (_connection != null) _retryLater(caseId);
    });

    _start(caseId);
  }

  Future<void> _start(String caseId) async {
    final connection = _connection;
    if (connection == null) return;
    try {
      await connection.start();
      await _join(caseId);
      _add(const ChatConnectionChanged(true));
    } catch (_) {
      _add(const ChatConnectionChanged(false));
      _retryLater(caseId);
    }
  }

  void _retryLater(String caseId) {
    _retryTimer?.cancel();
    _retryTimer = Timer(_retryAfter, () => _start(caseId));
  }

  Future<void> _join(String caseId) async {
    await _connection?.invoke('JoinCase', args: <Object>[caseId]);
  }

  Future<void> _close() async {
    _retryTimer?.cancel();
    final connection = _connection;
    // Cleared first so the close below is not taken as a lost connection.
    _connection = null;
    _controller = null;
    await connection?.stop();
  }

  @override
  Future<bool> sendMessage(String caseId, ChatMessageModel message) async {
    final connection = _connection;
    if (connection == null ||
        connection.state != HubConnectionState.Connected) {
      return false;
    }
    try {
      final result = await connection.invoke(
        'SendMessage',
        args: <Object>[message.toJson()],
      );
      final id = result is Map ? result['id']?.toString() : null;
      _add(
        ChatMessageAcked(
          clientId: message.clientId,
          id: id ?? message.clientId,
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> markSeen(String caseId) async {
    try {
      await _connection?.invoke('MarkSeen', args: <Object>[caseId]);
    } catch (_) {
      // Not being able to tell is not worth interrupting the chat for.
    }
  }

  void _add(ChatRealtimeEvent event) {
    final controller = _controller;
    if (controller != null && !controller.isClosed) controller.add(event);
  }

  Map<String, dynamic>? _firstMap(List<Object?>? args) {
    final first = args?.firstOrNull;
    return first is Map ? Map<String, dynamic>.from(first) : null;
  }
}
