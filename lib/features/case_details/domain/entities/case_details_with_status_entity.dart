import 'package:denta/features/case_details/domain/entities/case_details_entity.dart';
import 'package:equatable/equatable.dart';

/// A [CaseDetailsEntity] with what `GetCaseDetailsUseCase` works out from it.
class CaseDetailsWithStatusEntity extends Equatable {
  const CaseDetailsWithStatusEntity({
    required this.details,
    required this.progress,
    required this.canLogSession,
  });

  final CaseDetailsEntity details;

  /// Case progress from 0.0 to 1.0.
  final double progress;

  /// Whether the appointment time has passed, so a session can be logged.
  final bool canLogSession;

  @override
  List<Object?> get props => [details, progress, canLogSession];
}
