import 'package:equatable/equatable.dart';

import 'chat_message_entity.dart';
import 'message_status.dart';
import 'presence_status.dart';

/// Everything the live connection can tell the chat.
sealed class ChatRealtimeEvent extends Equatable {
  const ChatRealtimeEvent();

  @override
  List<Object?> get props => [];
}

/// A new message from the other person.
class ChatMessageReceived extends ChatRealtimeEvent {
  const ChatMessageReceived(this.message);
  final ChatMessageEntity message;

  @override
  List<Object?> get props => [message];
}

/// The server accepted one of my messages.
class ChatMessageAcked extends ChatRealtimeEvent {
  const ChatMessageAcked({required this.clientId, required this.id});
  final String clientId;
  final String id;

  @override
  List<Object?> get props => [clientId, id];
}

/// My messages became delivered or seen.
class ChatStatusChanged extends ChatRealtimeEvent {
  const ChatStatusChanged({required this.clientIds, required this.status});
  final List<String> clientIds;
  final MessageStatus status;

  @override
  List<Object?> get props => [clientIds, status];
}

class ChatPresenceChanged extends ChatRealtimeEvent {
  const ChatPresenceChanged(this.presence);
  final PresenceStatus presence;

  @override
  List<Object?> get props => [presence];
}

/// The other person started or stopped typing.
class ChatTypingChanged extends ChatRealtimeEvent {
  const ChatTypingChanged(this.isTyping);
  final bool isTyping;

  @override
  List<Object?> get props => [isTyping];
}

/// This device connected to, or lost, the live connection.
class ChatConnectionChanged extends ChatRealtimeEvent {
  const ChatConnectionChanged(this.isConnected);
  final bool isConnected;

  @override
  List<Object?> get props => [isConnected];
}
