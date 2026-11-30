import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_entity.dart';

abstract class ActiveCasesRepo {
  Future<Result<List<ActiveCaseEntity>>> getActiveCases();
}
