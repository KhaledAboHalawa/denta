import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/chat/domain/entities/chat_attachment_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_message_entity.dart';
import 'package:denta/features/chat/domain/entities/chat_realtime_event.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';
import 'package:denta/features/chat/domain/repositories/chat_repo.dart';
import 'package:denta/features/chat/domain/utils/merge_messages.dart';
import 'package:injectable/injectable.dart';

import '../datasources/chat_local_data_source.dart';
import '../datasources/chat_realtime_data_source.dart';
import '../datasources/chat_remote_data_source.dart';
import '../models/chat_message_model.dart';

@LazySingleton(as: ChatRepo)
class ChatRepoImpl implements ChatRepo {
  final ChatLocalDataSource chatLocalDataSource;
  final ChatRemoteDataSource chatRemoteDataSource;
  final ChatRealtimeDataSource chatRealtimeDataSource;
  ChatRepoImpl({
    required this.chatLocalDataSource,
    required this.chatRemoteDataSource,
    required this.chatRealtimeDataSource,
  });

  @override
  Stream<ChatRealtimeEvent> events(String caseId) {
    return chatRealtimeDataSource.events(caseId).asyncMap((event) async {
      await _persist(caseId, event);
      return event;
    });
  }

  /// Keeps the local copy in step with what the connection reports. The copy
  /// is a cache, so a failure here must never break the live chat.
  Future<void> _persist(String caseId, ChatRealtimeEvent event) async {
    try {
      switch (event) {
        case ChatMessageReceived(:final message):
          await chatLocalDataSource.upsert(caseId, [
            ChatMessageModel.fromEntity(message),
          ]);
        case ChatMessageAcked(:final clientId, :final id):
          await chatLocalDataSource.ack(clientId, id);
        case ChatStatusChanged(:final clientIds, :final status):
          await chatLocalDataSource.raiseStatus(clientIds, status);
        case ChatPresenceChanged() ||
            ChatTypingChanged() ||
            ChatConnectionChanged():
          break;
      }
    } catch (_) {}
  }

  @override
  Future<List<ChatMessageEntity>> getCachedMessages(String caseId) async {
    final cached = (await chatLocalDataSource.getMessages(caseId))
        .map((model) => model.toEntity());

    final messages = <ChatMessageEntity>[];
    for (final message in cached) {
      // A pending attachment that never finished uploading was cut short
      // (the app was closed): show it as failed so it can be retried.
      final interrupted =
          message.isMine &&
          message.status == MessageStatus.pending &&
          !(message.attachment?.isUploaded ?? true);
      if (interrupted) {
        final failed = message.copyWith(status: MessageStatus.failed);
        await saveMessage(caseId, failed);
        messages.add(failed);
      } else {
        messages.add(message);
      }
    }
    return messages;
  }

  @override
  Future<Result<List<ChatMessageEntity>>> refreshMessages(String caseId) async {
    final result = await chatRemoteDataSource.getMessages(caseId);
    return await result.when<Future<Result<List<ChatMessageEntity>>>>(
      success: (models) async {
        final local = (await chatLocalDataSource.getMessages(caseId))
            .map((model) => model.toEntity())
            .toList();
        final merged = mergeMessages(
          base: local,
          incoming: models.map((model) => model.toEntity()).toList(),
        );
        await chatLocalDataSource.upsert(
          caseId,
          merged.map(ChatMessageModel.fromEntity).toList(),
        );
        return Result.success(merged);
      },
      error: (failure) async => Result.error(failure),
    );
  }

  @override
  Future<void> saveMessage(String caseId, ChatMessageEntity message) {
    return chatLocalDataSource.upsert(caseId, [
      ChatMessageModel.fromEntity(message),
    ]);
  }

  @override
  Future<List<ChatMessageEntity>> getSendableMessages(String caseId) async {
    final pending = await chatLocalDataSource.getPending(caseId);
    return pending
        .map((model) => model.toEntity())
        .where((message) => message.isSendable)
        .toList();
  }

  @override
  Future<bool> sendMessage(String caseId, ChatMessageEntity message) async {
    try {
      return await chatRealtimeDataSource.sendMessage(
        caseId,
        ChatMessageModel.fromEntity(message),
      );
    } catch (_) {
      return false;
    }
  }

  @override
  Future<Result<String>> uploadAttachment(
    String caseId,
    ChatAttachmentEntity attachment, {
    void Function(double progress)? onProgress,
  }) {
    return chatRemoteDataSource.uploadAttachment(
      caseId: caseId,
      path: attachment.localPath ?? '',
      name: attachment.name,
      onProgress: onProgress,
    );
  }

  @override
  Future<void> markSeen(String caseId) async {
    try {
      await chatRealtimeDataSource.markSeen(caseId);
    } catch (_) {}
  }
}
