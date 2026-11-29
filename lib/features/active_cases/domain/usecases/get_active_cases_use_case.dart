import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_entity.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_with_progress_entity.dart';
import 'package:denta/features/active_cases/domain/repositories/active_cases_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetActiveCasesUseCase {
  final ActiveCasesRepo activeCasesRepo;
  GetActiveCasesUseCase({required this.activeCasesRepo});

  Future<Result<List<ActiveCaseWithProgressEntity>>> call() async {
    final result = await activeCasesRepo.getActiveCases();
    return result.when(
      success: (cases) => Result.success(
        cases
            .map(
              (activeCase) => ActiveCaseWithProgressEntity(
                activeCase: activeCase,
                progress: _progressOf(activeCase),
              ),
            )
            .toList(),
      ),
      error: (fail) => Result.error(fail),
    );
  }

  /// Share of the planned visits reached so far, between 0.0 and 1.0.
  double _progressOf(ActiveCaseEntity activeCase) {
    if (activeCase.totalVisits <= 0) return 0;
    return (activeCase.currentVisit / activeCase.totalVisits)
        .clamp(0.0, 1.0)
        .toDouble();
  }
}
