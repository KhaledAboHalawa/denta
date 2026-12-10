import 'dart:convert';

import 'package:denta/features/chat/domain/entities/chat_message_entity.dart';
import 'package:denta/features/chat/domain/entities/message_status.dart';

import 'chat_attachment_model.dart';

class ChatMessageModel {
  const ChatMessageModel({
    required this.clientId,
    required this.sentAt,
    required this.isMine,
    required this.status,
    this.id,
    this.text = '',
    this.attachment,
  });

  final String clientId;
  final String? id;
  final String text;
  final ChatAttachmentModel? attachment;
  final DateTime sentAt;
  final bool isMine;
  final MessageStatus status;

  /// From the server: `{ "id", "clientId", "text", "attachment": { "type",
  /// "name", "size", "url" }, "sentAt" (ISO 8601), "isMine", "status":
  /// "sent" | "delivered" | "seen" }`. `clientId` falls back to `id` for
  /// messages the other person wrote.
  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    final id = json['id']?.toString();
    final attachment = json['attachment'];
    return ChatMessageModel(
      clientId: json['clientId']?.toString() ?? id ?? '',
      id: id,
      text: json['text'] as String? ?? '',
      attachment: attachment is Map<String, dynamic>
          ? ChatAttachmentModel.fromJson(attachment)
          : null,
      sentAt: DateTime.parse(json['sentAt'] as String).toLocal(),
      isMine: json['isMine'] as bool? ?? false,
      status: MessageStatus.fromName(json['status'] as String?),
    );
  }

  factory ChatMessageModel.fromEntity(ChatMessageEntity entity) {
    final attachment = entity.attachment;
    return ChatMessageModel(
      clientId: entity.clientId,
      id: entity.id,
      text: entity.text,
      attachment: attachment == null
          ? null
          : ChatAttachmentModel.fromEntity(attachment),
      sentAt: entity.sentAt,
      isMine: entity.isMine,
      status: entity.status,
    );
  }

  /// A row of the local `messages` table.
  factory ChatMessageModel.fromMap(Map<String, Object?> row) {
    final attachment = row['attachment'] as String?;
    return ChatMessageModel(
      clientId: row['client_id'] as String,
      id: row['id'] as String?,
      text: row['text'] as String,
      attachment: attachment == null
          ? null
          : ChatAttachmentModel.fromJson(
              jsonDecode(attachment) as Map<String, dynamic>,
            ),
      sentAt: DateTime.fromMillisecondsSinceEpoch(row['sent_at'] as int),
      isMine: (row['is_mine'] as int) == 1,
      status: MessageStatus.fromName(row['status'] as String?),
    );
  }

  Map<String, Object?> toMap(String caseId) => {
    'client_id': clientId,
    'case_id': caseId,
    'id': id,
    'text': text,
    'attachment': attachment == null
        ? null
        : jsonEncode(attachment!.toLocalJson()),
    'sent_at': sentAt.millisecondsSinceEpoch,
    'is_mine': isMine ? 1 : 0,
    'status': status.name,
  };

  /// What is sent to the server when I write a message.
  Map<String, dynamic> toJson() => {
    'clientId': clientId,
    'text': text,
    'attachment': attachment?.toJson(),
    'sentAt': sentAt.toUtc().toIso8601String(),
  };

  ChatMessageEntity toEntity() {
    return ChatMessageEntity(
      clientId: clientId,
      id: id,
      text: text,
      attachment: attachment?.toEntity(),
      sentAt: sentAt,
      isMine: isMine,
      status: status,
    );
  }
}
