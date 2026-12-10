import 'package:injectable/injectable.dart';

import '../repositories/chat_repo.dart';

@lazySingleton
class FlushOutboxUseCase {
  final ChatRepo chatRepo;
  FlushOutboxUseCase({required this.chatRepo});

  /// Sends everything waiting in the outbox, oldest first. Stops at the first
  /// failure so the order is never mixed up; the rest waits for the next
  /// connection. The server must ignore a `clientId` it has already seen.
  Future<void> call(String caseId) async {
    final pending = await chatRepo.getSendableMessages(caseId);
    for (final message in pending) {
      final sent = await chatRepo.sendMessage(caseId, message);
      if (!sent) return;
    }
  }
}
