import 'package:injectable/injectable.dart';

import '../entities/chat_realtime_event.dart';
import '../repositories/chat_repo.dart';

@lazySingleton
class ObserveChatEventsUseCase {
  final ChatRepo chatRepo;
  ObserveChatEventsUseCase({required this.chatRepo});

  Stream<ChatRealtimeEvent> call(String caseId) => chatRepo.events(caseId);
}
