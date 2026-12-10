import 'dart:async';
import 'dart:math';

import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/features/chat/domain/entities/chat_attachment_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_limits.dart';
import 'package:denta/features/chat/domain/entities/chat_message_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_realtime_event.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:denta/features/chat/domain/entities/presence_status.dart';
import 'package:denta/features/chat/domain/usecases/flush_outbox_use_case.dart';
import 'package:denta/features/chat/domain/usecases/get_cached_messages_use_case.dart';
import 'package:denta/features/chat/domain/usecases/mark_seen_use_case.dart';
import 'package:denta/features/chat/domain/usecases/observe_chat_events_use_case.dart';
import 'package:denta/features/chat/domain/usecases/refresh_messages_use_case.dart';
import 'package:denta/features/chat/domain/usecases/send_attachment_use_case.dart';
import 'package:denta/features/chat/domain/usecases/send_message_use_case.dart';
import 'package:denta/features/chat/domain/utils/merge_messages.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'chat_event.dart';
part 'chat_state.dart';

/// Not a singleton on purpose: each opened chat starts clean. Provide it with
/// `BlocProvider(create: ...)`. Closing it closes the live connection.
@injectable
class ChatCubit extends Cubit<ChatState> {
  final ObserveChatEventsUseCase observeChatEventsUseCase;
  final GetCachedMessagesUseCase getCachedMessagesUseCase;
  final RefreshMessagesUseCase refreshMessagesUseCase;
  final SendMessageUseCase sendMessageUseCase;
  final FlushOutboxUseCase flushOutboxUseCase;
  final SendAttachmentUseCase sendAttachmentUseCase;
  final MarkSeenUseCase markSeenUseCase;

  ChatCubit({
    required this.observeChatEventsUseCase,
    required this.getCachedMessagesUseCase,
    required this.refreshMessagesUseCase,
    required this.sendMessageUseCase,
    required this.flushOutboxUseCase,
    required this.sendAttachmentUseCase,
    required this.markSeenUseCase,
  }) : super(const ChatState.initial());

  static final Random _random = Random();

  String? _caseId;
  StreamSubscription<ChatRealtimeEvent>? _subscription;
  Timer? _typingTimer;
  bool _isFlushing = false;

  void doIntent(ChatEvent event) {
    event.when(
      load: _load,
      sendText: _sendText,
      sendAttachment: _sendAttachment,
      retryAttachment: _retryAttachment,
    );
  }

  // ───────────── Loading ─────────────

  void _load(String caseId) async {
    if (state.messages.isLoading) return;
    _caseId = caseId;

    // What the device has is shown right away, with or without a connection.
    final cached = await getCachedMessagesUseCase(caseId);
    if (isClosed) return;
    emit(state.copyWith(messages: BaseState.loading(data: cached)));

    _subscription ??= observeChatEventsUseCase(caseId).listen(_onRealtimeEvent);

    final result = await refreshMessagesUseCase(caseId);
    if (isClosed) return;
    result.when(
      success: (history) => emit(
        state.copyWith(
          messages: BaseState.success(
            mergeMessages(
              base: history,
              incoming: state.messages.data ?? const [],
            ),
          ),
        ),
      ),
      error: (fail) => emit(
        state.copyWith(
          messages: BaseState.error(fail.message, data: state.messages.data),
        ),
      ),
    );
    _markSeen();
  }

  // ───────────── Live events ─────────────

  void _onRealtimeEvent(ChatRealtimeEvent event) {
    switch (event) {
      case ChatConnectionChanged(:final isConnected):
        emit(
          state.copyWith(
            isConnected: isConnected,
            // Without a connection nothing is known about the other person.
            presence: isConnected ? state.presence : PresenceStatus.offline,
            isOtherTyping: isConnected ? state.isOtherTyping : false,
          ),
        );
        if (isConnected) {
          _flushOutbox();
          _markSeen();
        }
      case ChatMessageReceived(:final message):
        _typingTimer?.cancel();
        emit(state.copyWith(isOtherTyping: false));
        _editMessages(
          (messages) => mergeMessages(base: messages, incoming: [message]),
        );
        _markSeen();
      case ChatMessageAcked(:final clientId, :final id):
        _editMessages(
          (messages) => [
            for (final message in messages)
              message.clientId == clientId
                  ? message.copyWith(
                      id: id,
                      status: message.status.furthestWith(MessageStatus.sent),
                    )
                  : message,
          ],
        );
      case ChatStatusChanged(:final clientIds, :final status):
        _editMessages(
          (messages) => [
            for (final message in messages)
              clientIds.contains(message.clientId)
                  ? message.copyWith(
                      status: message.status.furthestWith(status),
                    )
                  : message,
          ],
        );
      case ChatPresenceChanged(:final presence):
        emit(state.copyWith(presence: presence));
      case ChatTypingChanged(:final isTyping):
        _setTyping(isTyping);
    }
  }

  void _setTyping(bool isTyping) {
    _typingTimer?.cancel();
    if (isTyping) {
      // No new typing event means they stopped.
      _typingTimer = Timer(ChatLimits.typingTimeout, () {
        if (!isClosed) emit(state.copyWith(isOtherTyping: false));
      });
    }
    emit(state.copyWith(isOtherTyping: isTyping));
  }

  void _flushOutbox() async {
    final caseId = _caseId;
    if (caseId == null || _isFlushing) return;
    _isFlushing = true;
    try {
      await flushOutboxUseCase(caseId);
    } finally {
      _isFlushing = false;
    }
  }

  void _markSeen() {
    final caseId = _caseId;
    if (caseId != null) unawaited(markSeenUseCase(caseId));
  }

  // ───────────── Sending ─────────────

  void _sendText(String text) {
    final caseId = _caseId;
    final trimmed = text.trim();
    if (caseId == null || trimmed.isEmpty) return;

    // Shown at once, whatever the connection is. It waits in the outbox
    // (clock icon) until the server confirms it.
    final message = ChatMessageEntity(
      clientId: _newClientId(),
      text: trimmed,
      sentAt: DateTime.now(),
      isMine: true,
      status: MessageStatus.pending,
    );
    _editMessages((messages) => [...messages, message]);
    unawaited(sendMessageUseCase(caseId, message));
  }

  void _sendAttachment(ChatAttachmentEntity attachment) {
    if (_caseId == null) return;
    final message = ChatMessageEntity(
      clientId: _newClientId(),
      attachment: attachment,
      sentAt: DateTime.now(),
      isMine: true,
      status: MessageStatus.pending,
    );
    _editMessages((messages) => [...messages, message]);
    _uploadAndSend(message);
  }

  void _retryAttachment(String clientId) {
    final failed = state.messages.data
        ?.where(
          (m) => m.clientId == clientId && m.status == MessageStatus.failed,
        )
        .firstOrNull;
    if (failed == null) return;
    final message = failed.copyWith(status: MessageStatus.pending);
    _replaceMessage(message);
    _uploadAndSend(message);
  }

  void _uploadAndSend(ChatMessageEntity message) async {
    final caseId = _caseId;
    if (caseId == null) return;
    _setProgress(message.clientId, 0);
    final result = await sendAttachmentUseCase(
      caseId,
      message,
      onProgress: (progress) {
        if (!isClosed) _setProgress(message.clientId, progress);
      },
    );
    if (isClosed) return;
    _setProgress(message.clientId, null);
    result.when(
      // Merged, not replaced: the server's confirmation can arrive before the
      // upload result does, and must not be undone.
      success: (sent) => _editMessages(
        (messages) => mergeMessages(base: messages, incoming: [sent]),
      ),
      error: (_) =>
          _replaceMessage(message.copyWith(status: MessageStatus.failed)),
    );
  }

  // ───────────── State helpers ─────────────

  void _editMessages(
    List<ChatMessageEntity> Function(List<ChatMessageEntity> messages) edit,
  ) {
    final current = state.messages.data ?? const <ChatMessageEntity>[];
    emit(
      state.copyWith(
        messages: BaseState<List<ChatMessageEntity>>(
          status: state.messages.status,
          data: edit(current),
          error: state.messages.error,
        ),
      ),
    );
  }

  void _replaceMessage(ChatMessageEntity replacement) {
    _editMessages(
      (messages) => [
        for (final message in messages)
          message.clientId == replacement.clientId ? replacement : message,
      ],
    );
  }

  void _setProgress(String clientId, double? progress) {
    final updated = Map<String, double>.of(state.uploadProgress);
    if (progress == null) {
      updated.remove(clientId);
    } else {
      updated[clientId] = progress;
    }
    emit(state.copyWith(uploadProgress: updated));
  }

  static String _newClientId() =>
      '${DateTime.now().microsecondsSinceEpoch}-${_random.nextInt(1 << 30)}';

  @override
  Future<void> close() async {
    _typingTimer?.cancel();
    await _subscription?.cancel();
    return super.close();
  }
}
