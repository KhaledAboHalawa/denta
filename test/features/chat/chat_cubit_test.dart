import 'dart:async';

import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/core/errors/errors_handler.dart';
import 'package:denta/features/chat/domain/entities/chat_attachment_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_message_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_realtime_event.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:denta/features/chat/domain/repositories/chat_repo.dart';
import 'package:denta/features/chat/domain/usecases/flush_outbox_use_case.dart';
import 'package:denta/features/chat/domain/usecases/get_cached_messages_use_case.dart';
import 'package:denta/features/chat/domain/usecases/mark_seen_use_case.dart';
import 'package:denta/features/chat/domain/usecases/observe_chat_events_use_case.dart';
import 'package:denta/features/chat/domain/usecases/refresh_messages_use_case.dart';
import 'package:denta/features/chat/domain/usecases/send_attachment_use_case.dart';
import 'package:denta/features/chat/domain/usecases/send_message_use_case.dart';
import 'package:denta/features/chat/presentation/cubit/chat_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeChatRepo implements ChatRepo {
  final StreamController<ChatRealtimeEvent> controller =
      StreamController<ChatRealtimeEvent>.broadcast();

  bool connected = false;
  List<ChatMessageEntity> cached = [];
  Result<String> uploadResult = const Result.success('https://files/doc.pdf');

  /// The local copy, in the order messages were saved.
  final List<ChatMessageEntity> saved = [];
  final List<String> sentClientIds = [];
  int markSeenCalls = 0;

  @override
  Stream<ChatRealtimeEvent> events(String caseId) => controller.stream;

  @override
  Future<List<ChatMessageEntity>> getCachedMessages(String caseId) async =>
      cached;

  @override
  Future<Result<List<ChatMessageEntity>>> refreshMessages(
    String caseId,
  ) async => Result.success(cached);

  @override
  Future<void> saveMessage(String caseId, ChatMessageEntity message) async {
    final index = saved.indexWhere((m) => m.clientId == message.clientId);
    if (index == -1) {
      saved.add(message);
    } else {
      saved[index] = message;
    }
  }

  @override
  Future<List<ChatMessageEntity>> getSendableMessages(String caseId) async =>
      saved.where((m) => m.isSendable).toList();

  @override
  Future<bool> sendMessage(String caseId, ChatMessageEntity message) async {
    if (!connected) return false;
    sentClientIds.add(message.clientId);
    await saveMessage(caseId, message.copyWith(status: MessageStatus.sent));
    controller.add(
      ChatMessageAcked(
        clientId: message.clientId,
        id: 'srv-${message.clientId}',
      ),
    );
    return true;
  }

  @override
  Future<Result<String>> uploadAttachment(
    String caseId,
    ChatAttachmentEntity attachment, {
    void Function(double progress)? onProgress,
  }) async {
    onProgress?.call(1);
    return uploadResult;
  }

  @override
  Future<void> markSeen(String caseId) async => markSeenCalls++;
}

ChatCubit _makeCubit(_FakeChatRepo repo) => ChatCubit(
  observeChatEventsUseCase: ObserveChatEventsUseCase(chatRepo: repo),
  getCachedMessagesUseCase: GetCachedMessagesUseCase(chatRepo: repo),
  refreshMessagesUseCase: RefreshMessagesUseCase(chatRepo: repo),
  sendMessageUseCase: SendMessageUseCase(chatRepo: repo),
  flushOutboxUseCase: FlushOutboxUseCase(chatRepo: repo),
  sendAttachmentUseCase: SendAttachmentUseCase(chatRepo: repo),
  markSeenUseCase: MarkSeenUseCase(chatRepo: repo),
);

const _pdf = ChatAttachmentEntity(
  type: ChatAttachmentType.document,
  name: 'report.pdf',
  sizeBytes: 2048,
  localPath: '/tmp/report.pdf',
);

void main() {
  late _FakeChatRepo repo;
  late ChatCubit cubit;

  Future<void> loaded() async {
    cubit.doIntent(const ChatLoadEvent('1'));
    await pumpEventQueue();
  }

  List<ChatMessageEntity> messages() => cubit.state.messages.data!;

  setUp(() {
    repo = _FakeChatRepo();
    cubit = _makeCubit(repo);
  });

  tearDown(() async {
    await cubit.close();
    await repo.controller.close();
  });

  test('load shows what the device has, then the refreshed history', () async {
    repo.cached = [
      ChatMessageEntity(
        clientId: 'a',
        text: 'Hello',
        sentAt: DateTime(2026, 12, 8, 10),
        isMine: false,
        status: MessageStatus.sent,
      ),
    ];
    cubit.doIntent(const ChatLoadEvent('1'));
    await pumpEventQueue();

    expect(cubit.state.messages.isSuccess, isTrue);
    expect(messages().map((m) => m.clientId), ['a']);
  });

  test('a message written offline stays pending and shows at once', () async {
    await loaded();
    cubit.doIntent(const ChatSendTextEvent('  hi  '));
    await pumpEventQueue();

    expect(messages(), hasLength(1));
    expect(messages().single.text, 'hi');
    expect(messages().single.status, MessageStatus.pending);
    expect(repo.sentClientIds, isEmpty);
  });

  test('the outbox is sent in order when the connection returns', () async {
    await loaded();
    cubit.doIntent(const ChatSendTextEvent('first'));
    cubit.doIntent(const ChatSendTextEvent('second'));
    await pumpEventQueue();
    final written = messages().map((m) => m.clientId).toList();

    repo.connected = true;
    repo.controller.add(const ChatConnectionChanged(true));
    await pumpEventQueue();

    expect(repo.sentClientIds, written);
    expect(messages().map((m) => m.status), everyElement(MessageStatus.sent));
    expect(cubit.state.isConnected, isTrue);
  });

  test('a status never moves backwards', () async {
    repo.connected = true;
    await loaded();
    cubit.doIntent(const ChatSendTextEvent('hi'));
    await pumpEventQueue();
    final id = messages().single.clientId;

    repo.controller.add(
      ChatStatusChanged(clientIds: [id], status: MessageStatus.seen),
    );
    await pumpEventQueue();
    repo.controller.add(
      ChatStatusChanged(clientIds: [id], status: MessageStatus.delivered),
    );
    await pumpEventQueue();

    expect(messages().single.status, MessageStatus.seen);
  });

  test('a received message is added once and marked as seen', () async {
    await loaded();
    final incoming = ChatMessageEntity(
      clientId: 'p1',
      id: 'p1',
      text: 'Hey Doc!',
      sentAt: DateTime(2026, 12, 8, 10),
      isMine: false,
      status: MessageStatus.sent,
    );
    repo.controller.add(ChatMessageReceived(incoming));
    repo.controller.add(ChatMessageReceived(incoming));
    await pumpEventQueue();

    expect(messages(), hasLength(1));
    expect(repo.markSeenCalls, greaterThan(0));
  });

  test('typing and presence follow the events', () async {
    await loaded();
    repo.controller.add(const ChatTypingChanged(true));
    await pumpEventQueue();
    expect(cubit.state.isOtherTyping, isTrue);

    repo.controller.add(
      ChatMessageReceived(
        ChatMessageEntity(
          clientId: 'p1',
          text: 'Hi',
          sentAt: DateTime(2026, 12, 8, 10),
          isMine: false,
          status: MessageStatus.sent,
        ),
      ),
    );
    await pumpEventQueue();
    expect(cubit.state.isOtherTyping, isFalse);
  });

  test('a failed upload can be retried', () async {
    repo.connected = true;
    repo.uploadResult = Result.error(
      Failure(statusCode: 500, message: 'boom', success: false, status: 500),
    );
    await loaded();

    cubit.doIntent(const ChatSendAttachmentEvent(_pdf));
    await pumpEventQueue();
    expect(messages().single.status, MessageStatus.failed);
    expect(cubit.state.uploadProgress, isEmpty);

    repo.uploadResult = const Result.success('https://files/report.pdf');
    cubit.doIntent(ChatRetryAttachmentEvent(messages().single.clientId));
    await pumpEventQueue();

    expect(messages().single.status, MessageStatus.sent);
    expect(messages().single.attachment!.url, 'https://files/report.pdf');
  });
}
