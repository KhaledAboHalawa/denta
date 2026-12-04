import 'package:denta/features/case_details/domain/entities/case_session_status.dart';
import 'package:equatable/equatable.dart';

/// One treatment session of a case. Plain data only.
class CaseSessionEntity extends Equatable {
  const CaseSessionEntity({
    required this.id,
    required this.number,
    required this.date,
    required this.status,
    required this.note,
    required this.photoUrls,
  });

  final String id;
  final int number;
  final DateTime date;
  final CaseSessionStatus status;

  /// What was done in the session. Empty for a scheduled one.
  final String note;
  final List<String> photoUrls;

  @override
  List<Object?> get props => [id, number, date, status, note, photoUrls];
}
