import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/log_session/domain/entities/log_session_outcome.dart';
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

  /// Cleans the note, drops a next appointment that is not needed, sends the
  /// session and says what it led to. [referCase] only counts when the
  /// session completes the case. Validate first with
  /// `LogSessionRulesUseCase`.
  Future<Result<LogSessionOutcome>> call(
    LogSessionParams params, {
    required bool isFinalVisit,
    bool referCase = false,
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
    final outcome = logSessionRulesUseCase.outcomeOf(
      isFinalVisit: isFinalVisit,
      extraVisitNeeded: params.extraVisitNeeded,
      referCase: referCase,
    );

    final result = await logSessionRepo.logSession(
      cleaned,
      completeCase: outcome != LogSessionOutcome.sessionSaved,
      referCase: outcome == LogSessionOutcome.referralRequested,
    );
    return result.when(
      success: (_) => Result.success(outcome),
      error: (fail) => Result.error(fail),
    );
  }
}
