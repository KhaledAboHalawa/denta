import 'package:denta/features/chat/domain/entities/chat_realtime_event.dart';

import '../models/chat_message_model.dart';

/// The live connection of the chat. It is one object for the whole app, and
/// opening a chat replaces the connection of the previous one.
abstract class ChatRealtimeDataSource {
  /// Connects and joins the chat of [caseId]. Cancelling the subscription
  /// disconnects. A lost connection is retried by itself and reported with
  /// `ChatConnectionChanged`.
  Stream<ChatRealtimeEvent> events(String caseId);

  /// Hands the message to the server. False when there is no connection. The
  /// server's confirmation comes back as a `ChatMessageAcked` event.
  Future<bool> sendMessage(String caseId, ChatMessageModel message);

  /// Tells the other person that I read the conversation.
  Future<void> markSeen(String caseId);
}
