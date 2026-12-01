import 'package:denta/features/request_case/domain/entities/case_request_field.dart';
import 'package:denta/features/request_case/domain/entities/case_request_limits.dart';
import 'package:denta/features/request_case/domain/entities/request_case_params.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class ValidateCaseRequestUseCase {
  /// The required fields of [params] that are missing or invalid. Empty
  /// means the request can be submitted. Keywords, questions and photos are
  /// optional.
  Set<CaseRequestField> call(RequestCaseParams params) {
    final requirements = params.requirements.trim();
    final start = params.availabilityStart;
    final end = params.availabilityEnd;

    return {
      if (params.caseType == null) CaseRequestField.caseType,
      if (requirements.isEmpty ||
          requirements.length > CaseRequestLimits.requirementsMaxLength)
        CaseRequestField.requirements,
      if (start == null || end == null || end.isBefore(start))
        CaseRequestField.availability,
      if (params.clinicLocation.trim().isEmpty) CaseRequestField.clinicLocation,
      if (params.supervisorName.trim().isEmpty) CaseRequestField.supervisorName,
    };
  }
}
