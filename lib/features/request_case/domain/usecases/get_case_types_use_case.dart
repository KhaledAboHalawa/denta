import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:denta/features/request_case/domain/repositories/request_case_repo.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetCaseTypesUseCase {
  final RequestCaseRepo requestCaseRepo;
  GetCaseTypesUseCase({required this.requestCaseRepo});

  Future<Result<List<CaseTypeEntity>>> call() async {
    return await requestCaseRepo.getCaseTypes();
  }
}
