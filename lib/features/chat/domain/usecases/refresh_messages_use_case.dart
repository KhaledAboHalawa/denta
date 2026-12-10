import 'package:denta/core/config/base_response/result.dart';
import 'package:injectable/injectable.dart';

import '../entities/chat_message_entity.dart';
import '../repositories/chat_repo.dart';

@lazySingleton
class RefreshMessagesUseCase {
  final ChatRepo chatRepo;
  RefreshMessagesUseCase({required this.chatRepo});

  Future<Result<List<ChatMessageEntity>>> call(String caseId) =>
      chatRepo.refreshMessages(caseId);
}
