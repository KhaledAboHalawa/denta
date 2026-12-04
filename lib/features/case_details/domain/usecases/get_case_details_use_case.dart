import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/shared/cases/calculate_case_progress_use_case.dart';
import 'package:denta/features/case_details/domain/entities/case_details_with_status_entity.dart';
import 'package:denta/features/case_details/domain/repositories/case_details_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCaseDetailsUseCase {
  final CaseDetailsRepo caseDetailsRepo;
  final CalculateCaseProgressUseCase calculateCaseProgressUseCase;
  GetCaseDetailsUseCase({
    required this.caseDetailsRepo,
    required this.calculateCaseProgressUseCase,
  });

  /// The case with its sessions newest first, its progress, and whether a
  /// session can be logged yet (once the appointment time has passed).
  Future<Result<CaseDetailsWithStatusEntity>> call(String caseId) async {
    final result = await caseDetailsRepo.getCaseDetails(caseId);
    return result.when(
      success: (details) => Result.success(
        CaseDetailsWithStatusEntity(
          details: details.copyWith(
            sessions: [...details.sessions]
              ..sort((a, b) => b.number.compareTo(a.number)),
          ),
          progress: calculateCaseProgressUseCase(
            currentVisit: details.currentVisit,
            totalVisits: details.totalVisits,
          ),
          canLogSession: !DateTime.now().isBefore(details.appointment),
        ),
      ),
      error: (fail) => Result.error(fail),
    );
  }
}
