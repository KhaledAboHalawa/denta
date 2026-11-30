import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/active_cases/data/datasources/active_cases_data_source.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_entity.dart';
import 'package:denta/features/active_cases/domain/repositories/active_cases_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ActiveCasesRepo)
class ActiveCasesRepoImpl implements ActiveCasesRepo {
  final ActiveCasesDataSource activeCasesDataSource;
  ActiveCasesRepoImpl({required this.activeCasesDataSource});

  @override
  Future<Result<List<ActiveCaseEntity>>> getActiveCases() async {
    final result = await activeCasesDataSource.getActiveCases();
    return result.when(
      success: (res) => Result.success(res.map((e) => e.toEntity()).toList()),
      error: (fail) => Result.error(fail),
    );
  }
}
