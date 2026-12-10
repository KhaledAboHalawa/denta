import 'package:injectable/injectable.dart';

import '../repositories/chat_repo.dart';

@lazySingleton
class MarkSeenUseCase {
  final ChatRepo chatRepo;
  MarkSeenUseCase({required this.chatRepo});

  Future<void> call(String caseId) => chatRepo.markSeen(caseId);
}
