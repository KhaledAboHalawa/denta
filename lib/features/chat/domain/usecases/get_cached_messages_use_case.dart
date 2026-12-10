import 'package:injectable/injectable.dart';

import '../entities/chat_message_entity.dart';
import '../repositories/chat_repo.dart';

@lazySingleton
class GetCachedMessagesUseCase {
  final ChatRepo chatRepo;
  GetCachedMessagesUseCase({required this.chatRepo});

  Future<List<ChatMessageEntity>> call(String caseId) =>
      chatRepo.getCachedMessages(caseId);
}
