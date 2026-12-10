part of 'chat_cubit.dart';

sealed class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];

  T when<T>({
    required T Function(String caseId) load,
    required T Function(String text) sendText,
    required T Function(ChatAttachmentEntity attachment) sendAttachment,
    required T Function(String clientId) retryAttachment,
  }) {
    return switch (this) {
      ChatLoadEvent event => load(event.caseId),
      ChatSendTextEvent event => sendText(event.text),
      ChatSendAttachmentEvent event => sendAttachment(event.attachment),
      ChatRetryAttachmentEvent event => retryAttachment(event.clientId),
    };
  }
}

class ChatLoadEvent extends ChatEvent {
  final String caseId;
  const ChatLoadEvent(this.caseId);

  @override
  List<Object?> get props => [caseId];
}

class ChatSendTextEvent extends ChatEvent {
  final String text;
  const ChatSendTextEvent(this.text);

  @override
  List<Object?> get props => [text];
}

class ChatSendAttachmentEvent extends ChatEvent {
  final ChatAttachmentEntity attachment;
  const ChatSendAttachmentEvent(this.attachment);

  @override
  List<Object?> get props => [attachment];
}

/// Tap on an attachment whose upload failed.
class ChatRetryAttachmentEvent extends ChatEvent {
  final String clientId;
  const ChatRetryAttachmentEvent(this.clientId);

  @override
  List<Object?> get props => [clientId];
}
