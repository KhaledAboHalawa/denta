import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/log_session/domain/entities/log_session_params.dart';
import 'package:denta/features/log_session/domain/repositories/log_session_repo.dart';
import 'package:denta/features/log_session/domain/usecases/log_session_rules_use_case.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SubmitLogSessionUseCase {
  final LogSessionRepo logSessionRepo;
  final LogSessionRulesUseCase logSessionRulesUseCase;
  SubmitLogSessionUseCase({
    required this.logSessionRepo,
    required this.logSessionRulesUseCase,
  });

  /// Cleans the note, drops a next appointment that is not needed, and
  /// sends the session. Validate first with `LogSessionRulesUseCase`.
  Future<Result<bool>> call(
    LogSessionParams params, {
    required bool isFinalVisit,
  }) async {
    final needsNext = logSessionRulesUseCase.needsNextAppointment(
      isFinalVisit: isFinalVisit,
      extraVisitNeeded: params.extraVisitNeeded,
    );
    final cleaned = LogSessionParams(
      caseId: params.caseId,
      note: params.note.trim(),
      photoPaths: params.photoPaths,
      nextAppointment: needsNext ? params.nextAppointment : null,
      extraVisitNeeded: params.extraVisitNeeded,
    );
    return await logSessionRepo.logSession(
      cleaned,
      completeCase: logSessionRulesUseCase.shouldCompleteCase(
        isFinalVisit: isFinalVisit,
        extraVisitNeeded: params.extraVisitNeeded,
      ),
    );
  }
}
