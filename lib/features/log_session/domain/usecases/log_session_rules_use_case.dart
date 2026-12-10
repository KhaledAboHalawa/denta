import 'package:denta/features/log_session/domain/entities/log_session_field.dart';
import 'package:denta/features/log_session/domain/entities/log_session_limits.dart';
import 'package:denta/features/log_session/domain/entities/log_session_outcome.dart';
import 'package:denta/features/log_session/domain/entities/log_session_params.dart';
import 'package:injectable/injectable.dart';

/// Rules of the log session form: which visit is the last, when the next
/// appointment is needed, what is valid and how the photos list behaves.
@lazySingleton
class LogSessionRulesUseCase {
  /// The last planned visit of the case.
  bool isFinalVisit({required int currentVisit, required int totalVisits}) =>
      totalVisits - currentVisit <= 1;

  /// Every visit but the last schedules the next one. The last one does
  /// only if an extra visit is needed.
  bool needsNextAppointment({
    required bool isFinalVisit,
    required bool extraVisitNeeded,
  }) => !isFinalVisit || extraVisitNeeded;

  /// Logging the last visit without an extra one completes the case.
  bool shouldCompleteCase({
    required bool isFinalVisit,
    required bool extraVisitNeeded,
  }) => isFinalVisit && !extraVisitNeeded;

  /// What saving the session leads to. [referCase] only counts when the
  /// session completes the case.
  LogSessionOutcome outcomeOf({
    required bool isFinalVisit,
    required bool extraVisitNeeded,
    required bool referCase,
  }) {
    if (!shouldCompleteCase(
      isFinalVisit: isFinalVisit,
      extraVisitNeeded: extraVisitNeeded,
    )) {
      return LogSessionOutcome.sessionSaved;
    }
    return referCase
        ? LogSessionOutcome.referralRequested
        : LogSessionOutcome.caseCompleted;
  }

  /// The fields of [params] that are missing or invalid. Empty means the
  /// session can be saved. Photos are optional.
  Set<LogSessionField> validate(
    LogSessionParams params, {
    required bool isFinalVisit,
  }) {
    final note = params.note.trim();
    final nextAppointment = params.nextAppointment;
    final needsNext = needsNextAppointment(
      isFinalVisit: isFinalVisit,
      extraVisitNeeded: params.extraVisitNeeded,
    );

    return {
      if (note.isEmpty || note.length > LogSessionLimits.noteMaxLength)
        LogSessionField.note,
      if (needsNext &&
          (nextAppointment == null || !nextAppointment.isAfter(DateTime.now())))
        LogSessionField.nextAppointment,
    };
  }

  /// Adds the [picked] photos, skipping duplicates and anything past the
  /// photo limit.
  List<String> addPhotos(List<String> current, List<String> picked) {
    final merged = [
      ...current,
      ...picked.where((path) => !current.contains(path)),
    ];
    return merged.take(LogSessionLimits.maxPhotos).toList();
  }
}
