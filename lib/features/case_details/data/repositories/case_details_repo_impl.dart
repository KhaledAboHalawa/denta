import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/case_details/data/datasources/case_details_data_source.dart';
import 'package:denta/features/case_details/domain/entities/case_details_entity.dart';
import 'package:denta/features/case_details/domain/repositories/case_details_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CaseDetailsRepo)
class CaseDetailsRepoImpl implements CaseDetailsRepo {
  final CaseDetailsDataSource caseDetailsDataSource;
  CaseDetailsRepoImpl({required this.caseDetailsDataSource});

  @override
  Future<Result<CaseDetailsEntity>> getCaseDetails(String caseId) async {
    final result = await caseDetailsDataSource.getCaseDetails(caseId);
    return result.when(
      success: (res) => Result.success(res.toEntity()),
      error: (fail) => Result.error(fail),
    );
  }
}
