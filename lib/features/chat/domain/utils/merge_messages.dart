import '../entities/chat_attachment_entity.dart';
import '../entities/chat_message_entity.dart';

/// Combines two lists of the same conversation into one, oldest first.
///
/// Messages are matched by `clientId`. For a match the [incoming] copy wins,
/// except that the status never goes backwards and what only this device
/// knows (the local file of an attachment) is kept.
List<ChatMessageEntity> mergeMessages({
  required List<ChatMessageEntity> base,
  required List<ChatMessageEntity> incoming,
}) {
  final byClientId = {for (final message in base) message.clientId: message};

  for (final message in incoming) {
    final existing = byClientId[message.clientId];
    byClientId[message.clientId] = existing == null
        ? message
        : message.copyWith(
            id: message.id ?? existing.id,
            status: existing.status.furthestWith(message.status),
            attachment: _mergeAttachment(
              existing.attachment,
              message.attachment,
            ),
          );
  }

  return byClientId.values.toList()..sort((a, b) {
    final byTime = a.sentAt.compareTo(b.sentAt);
    return byTime != 0 ? byTime : a.clientId.compareTo(b.clientId);
  });
}

ChatAttachmentEntity? _mergeAttachment(
  ChatAttachmentEntity? existing,
  ChatAttachmentEntity? incoming,
) {
  if (incoming == null) return existing;
  return incoming.copyWith(localPath: existing?.localPath);
}
