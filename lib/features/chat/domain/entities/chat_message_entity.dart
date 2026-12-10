import 'package:equatable/equatable.dart';

import 'chat_attachment_entity.dart';
import 'message_status.dart';

class ChatMessageEntity extends Equatable {
  const ChatMessageEntity({
    required this.clientId,
    required this.sentAt,
    required this.isMine,
    required this.status,
    this.id,
    this.text = '',
    this.attachment,
  });

  /// Made on this device when the message is written. It never changes, so
  /// the server's answers can be matched back to the message and a resend
  /// is never counted twice.
  final String clientId;

  /// The server's id. Null until the server confirmed the message.
  final String? id;

  final String text;
  final ChatAttachmentEntity? attachment;
  final DateTime sentAt;

  /// True for what the student wrote, false for what the patient wrote.
  final bool isMine;
  final MessageStatus status;

  /// In the outbox and ready to go. An attachment can only be sent after its
  /// upload finished.
  bool get isSendable =>
      isMine &&
      status == MessageStatus.pending &&
      (attachment?.isUploaded ?? true);

  ChatMessageEntity copyWith({
    String? id,
    ChatAttachmentEntity? attachment,
    MessageStatus? status,
  }) {
    return ChatMessageEntity(
      clientId: clientId,
      id: id ?? this.id,
      text: text,
      attachment: attachment ?? this.attachment,
      sentAt: sentAt,
      isMine: isMine,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    clientId,
    id,
    text,
    attachment,
    sentAt,
    isMine,
    status,
  ];
}
