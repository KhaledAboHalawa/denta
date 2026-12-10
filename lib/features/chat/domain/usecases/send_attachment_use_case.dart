import 'package:denta/core/config/base_response/result.dart';
import 'package:injectable/injectable.dart';

import '../entities/chat_message_entity.dart';
import '../entities/message_status.dart';
import '../repositories/chat_repo.dart';

@lazySingleton
class SendAttachmentUseCase {
  final ChatRepo chatRepo;
  SendAttachmentUseCase({required this.chatRepo});

  /// Uploads the file of [message], then sends the message with the url the
  /// server gave back. On a failed upload the message is saved as `failed`.
  /// Attachments are not retried by themselves: the person taps to retry.
  Future<Result<ChatMessageEntity>> call(
    String caseId,
    ChatMessageEntity message, {
    void Function(double progress)? onProgress,
  }) async {
    final attachment = message.attachment;
    if (attachment == null) return Result.success(message);

    // Saved first so a message does not vanish if the app is closed mid-upload.
    await chatRepo.saveMessage(caseId, message);
    final uploaded = await chatRepo.uploadAttachment(
      caseId,
      attachment,
      onProgress: onProgress,
    );

    return await uploaded.when<Future<Result<ChatMessageEntity>>>(
      success: (url) async {
        final sendable = message.copyWith(
          attachment: attachment.copyWith(url: url),
        );
        await chatRepo.saveMessage(caseId, sendable);
        await chatRepo.sendMessage(caseId, sendable);
        return Result.success(sendable);
      },
      error: (failure) async {
        await chatRepo.saveMessage(
          caseId,
          message.copyWith(status: MessageStatus.failed),
        );
        return Result.error(failure);
      },
    );
  }
}
