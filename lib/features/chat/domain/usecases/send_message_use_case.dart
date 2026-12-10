import 'package:injectable/injectable.dart';

import '../entities/chat_message_entity.dart';
import '../repositories/chat_repo.dart';

@lazySingleton
class SendMessageUseCase {
  final ChatRepo chatRepo;
  SendMessageUseCase({required this.chatRepo});

  /// Saves the message in the outbox first, then tries to send it. With no
  /// connection it just stays pending, and [FlushOutboxUseCase] sends it as
  /// soon as the connection is back.
  Future<void> call(String caseId, ChatMessageEntity message) async {
    await chatRepo.saveMessage(caseId, message);
    await chatRepo.sendMessage(caseId, message);
  }
}
