import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/shared/cases/calculate_case_progress_use_case.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_with_progress_entity.dart';
import 'package:denta/features/active_cases/domain/repositories/active_cases_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetActiveCasesUseCase {
  final ActiveCasesRepo activeCasesRepo;
  final CalculateCaseProgressUseCase calculateCaseProgressUseCase;
  GetActiveCasesUseCase({
    required this.activeCasesRepo,
    required this.calculateCaseProgressUseCase,
  });

  Future<Result<List<ActiveCaseWithProgressEntity>>> call() async {
    final result = await activeCasesRepo.getActiveCases();
    return result.when(
      success: (cases) => Result.success(
        cases
            .map(
              (activeCase) => ActiveCaseWithProgressEntity(
                activeCase: activeCase,
                progress: calculateCaseProgressUseCase(
                  currentVisit: activeCase.currentVisit,
                  totalVisits: activeCase.totalVisits,
                ),
              ),
            )
            .toList(),
      ),
      error: (fail) => Result.error(fail),
    );
  }
}
