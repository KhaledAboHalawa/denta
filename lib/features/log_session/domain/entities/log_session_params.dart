import 'package:denta/features/log_session/data/models/log_session_request_model.dart';
import 'package:equatable/equatable.dart';

/// A session as the log session form fills it in. Data only: it is the
/// form's working copy in the cubit state. The rules live in the use cases.
class LogSessionParams extends Equatable {
  const LogSessionParams({
    this.caseId = '',
    this.note = '',
    this.photoPaths = const [],
    this.nextAppointment,
    this.extraVisitNeeded = false,
  });

  final String caseId;
  final String note;
  final List<String> photoPaths;
  final DateTime? nextAppointment;

  /// Only used when this is the case's last visit.
  final bool extraVisitNeeded;

  LogSessionParams copyWith({
    String? caseId,
    String? note,
    List<String>? photoPaths,
    DateTime? nextAppointment,
    bool? extraVisitNeeded,
  }) {
    return LogSessionParams(
      caseId: caseId ?? this.caseId,
      note: note ?? this.note,
      photoPaths: photoPaths ?? this.photoPaths,
      nextAppointment: nextAppointment ?? this.nextAppointment,
      extraVisitNeeded: extraVisitNeeded ?? this.extraVisitNeeded,
    );
  }

  LogSessionRequestModel toModel({
    required bool completeCase,
    required bool referCase,
  }) {
    return LogSessionRequestModel(
      caseId: caseId,
      note: note,
      photoPaths: photoPaths,
      nextAppointment: nextAppointment,
      completeCase: completeCase,
      referCase: referCase,
    );
  }

  @override
  List<Object?> get props => [
    caseId,
    note,
    photoPaths,
    nextAppointment,
    extraVisitNeeded,
  ];
}
