import 'package:equatable/equatable.dart';

import 'active_case_entity.dart';

/// An [ActiveCaseEntity] together with its progress, which
/// `GetActiveCasesUseCase` calculates.
class ActiveCaseWithProgressEntity extends Equatable {
  const ActiveCaseWithProgressEntity({
    required this.activeCase,
    required this.progress,
  });

  final ActiveCaseEntity activeCase;

  /// Case progress from 0.0 to 1.0.
  final double progress;

  @override
  List<Object?> get props => [activeCase, progress];
}
