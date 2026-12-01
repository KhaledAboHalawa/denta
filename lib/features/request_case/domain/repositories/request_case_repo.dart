import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:denta/features/request_case/domain/entities/request_case_params.dart';

abstract class RequestCaseRepo {
  Future<Result<List<CaseTypeEntity>>> getCaseTypes();
  Future<Result<bool>> submitCaseRequest(RequestCaseParams params);
}
