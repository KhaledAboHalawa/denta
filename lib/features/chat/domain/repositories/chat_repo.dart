import 'package:denta/core/config/base_response/result.dart';

import '../entities/chat_attachment_entity.dart';
import '../entities/chat_message_entity.dart';
import '../entities/chat_realtime_event.dart';

abstract class ChatRepo {
  /// Opens the live connection for [caseId]. Cancelling the subscription
  /// closes it. Every event is saved on the device before it is delivered.
  Stream<ChatRealtimeEvent> events(String caseId);

  /// What this device already has, available without a connection.
  Future<List<ChatMessageEntity>> getCachedMessages(String caseId);

  /// Downloads the history and merges it with what is on the device.
  Future<Result<List<ChatMessageEntity>>> refreshMessages(String caseId);

  /// Inserts or updates a message in the local copy.
  Future<void> saveMessage(String caseId, ChatMessageEntity message);

  /// The outbox: my pending messages that can go out now, oldest first.
  Future<List<ChatMessageEntity>> getSendableMessages(String caseId);

  /// Hands the message to the live connection. False when there is no
  /// connection, in which case it simply stays in the outbox.
  Future<bool> sendMessage(String caseId, ChatMessageEntity message);

  /// Uploads the file of [attachment] and returns its url.
  Future<Result<String>> uploadAttachment(
    String caseId,
    ChatAttachmentEntity attachment, {
    void Function(double progress)? onProgress,
  });

  /// Tells the other person that I read the conversation.
  Future<void> markSeen(String caseId);
}
