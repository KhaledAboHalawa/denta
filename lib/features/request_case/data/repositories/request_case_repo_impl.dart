import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/request_case/data/datasources/request_case_data_source.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:denta/features/request_case/domain/entities/request_case_params.dart';
import 'package:denta/features/request_case/domain/repositories/request_case_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: RequestCaseRepo)
class RequestCaseRepoImpl implements RequestCaseRepo {
  final RequestCaseDataSource requestCaseDataSource;
  RequestCaseRepoImpl({required this.requestCaseDataSource});

  @override
  Future<Result<List<CaseTypeEntity>>> getCaseTypes() async {
    final result = await requestCaseDataSource.getCaseTypes();
    return result.when(
      success: (res) => Result.success(res.map((e) => e.toEntity()).toList()),
      error: (fail) => Result.error(fail),
    );
  }

  @override
  Future<Result<bool>> submitCaseRequest(RequestCaseParams params) async {
    return await requestCaseDataSource.submitCaseRequest(params.toModel());
  }
}
