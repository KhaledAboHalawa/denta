import 'dart:async';

import 'package:denta/features/chat/domain/entities/chat_message_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_realtime_event.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:denta/features/chat/domain/entities/presence_status.dart';
import 'package:injectable/injectable.dart';

import '../models/chat_message_model.dart';
import 'chat_realtime_data_source.dart';

/// Stands in for the SignalR hub until the backend is ready. This is the one
/// registered in the DI; to use the real one move the annotation to
/// `SignalRChatDataSource`.
@LazySingleton(as: ChatRealtimeDataSource)
class MockChatRealtimeDataSource implements ChatRealtimeDataSource {
  /// What the chat header shows.
  static const PresenceStatus presence = PresenceStatus.online;

  /// When true the patient answers each message: delivered, seen, typing,
  /// and then a reply.
  static const bool autoReply = true;

  StreamController<ChatRealtimeEvent>? _controller;
  final List<Timer> _timers = [];
  bool _connected = false;

  @override
  Stream<ChatRealtimeEvent> events(String caseId) {
    late final StreamController<ChatRealtimeEvent> controller;
    controller = StreamController<ChatRealtimeEvent>(
      onListen: () {
        _connected = true;
        controller.add(const ChatConnectionChanged(true));
        controller.add(const ChatPresenceChanged(presence));
      },
      onCancel: () {
        _connected = false;
        for (final timer in _timers) {
          timer.cancel();
        }
        _timers.clear();
        _controller = null;
      },
    );
    _controller = controller;
    return controller.stream;
  }

  /// For manual testing: drops or restores the connection.
  void simulateConnection({required bool connected}) {
    _connected = connected;
    _controller?.add(ChatConnectionChanged(connected));
  }

  @override
  Future<bool> sendMessage(String caseId, ChatMessageModel message) async {
    if (!_connected) return false;
    await Future.delayed(const Duration(milliseconds: 300));
    final controller = _controller;
    if (controller == null || !_connected) return false;

    controller.add(
      ChatMessageAcked(
        clientId: message.clientId,
        id: 'srv-${message.clientId}',
      ),
    );
    _later(const Duration(milliseconds: 800), () {
      controller.add(
        ChatStatusChanged(
          clientIds: [message.clientId],
          status: MessageStatus.delivered,
        ),
      );
    });
    _later(const Duration(milliseconds: 1800), () {
      controller.add(
        ChatStatusChanged(
          clientIds: [message.clientId],
          status: MessageStatus.seen,
        ),
      );
    });
    if (autoReply) {
      _later(const Duration(milliseconds: 2200), () {
        controller.add(const ChatTypingChanged(true));
      });
      _later(const Duration(milliseconds: 4500), () {
        final now = DateTime.now();
        controller.add(
          ChatMessageReceived(
            ChatMessageEntity(
              clientId: 'reply-${now.microsecondsSinceEpoch}',
              id: 'reply-${now.microsecondsSinceEpoch}',
              text: 'Thank you, doctor!',
              sentAt: now,
              isMine: false,
              status: MessageStatus.sent,
            ),
          ),
        );
      });
    }
    return true;
  }

  @override
  Future<void> markSeen(String caseId) async {}

  void _later(Duration after, void Function() action) {
    _timers.add(
      Timer(after, () {
        if (_controller != null) action();
      }),
    );
  }
}
