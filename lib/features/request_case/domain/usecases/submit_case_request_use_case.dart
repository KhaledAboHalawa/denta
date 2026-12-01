import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/request_case/domain/entities/request_case_params.dart';
import 'package:denta/features/request_case/domain/repositories/request_case_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class SubmitCaseRequestUseCase {
  final RequestCaseRepo requestCaseRepo;
  SubmitCaseRequestUseCase({required this.requestCaseRepo});

  /// Cleans the text fields, then sends the request. Validate first with
  /// `ValidateCaseRequestUseCase`.
  Future<Result<bool>> call(RequestCaseParams params) async {
    final cleaned = params.copyWith(
      requirements: params.requirements.trim(),
      clinicLocation: params.clinicLocation.trim(),
      supervisorName: params.supervisorName.trim(),
    );
    return await requestCaseRepo.submitCaseRequest(cleaned);
  }
}
