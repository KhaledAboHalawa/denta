import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/log_session/data/datasources/log_session_data_source.dart';
import 'package:denta/features/log_session/domain/entities/log_session_params.dart';
import 'package:denta/features/log_session/domain/repositories/log_session_repo.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LogSessionRepo)
class LogSessionRepoImpl implements LogSessionRepo {
  final LogSessionDataSource logSessionDataSource;
  LogSessionRepoImpl({required this.logSessionDataSource});

  @override
  Future<Result<bool>> logSession(
    LogSessionParams params, {
    required bool completeCase,
    required bool referCase,
  }) async {
    return await logSessionDataSource.logSession(
      params.toModel(completeCase: completeCase, referCase: referCase),
    );
  }
}
