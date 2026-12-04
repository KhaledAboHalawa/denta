import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/case_details/domain/entities/case_details_entity.dart';

abstract class CaseDetailsRepo {
  Future<Result<CaseDetailsEntity>> getCaseDetails(String caseId);
}
