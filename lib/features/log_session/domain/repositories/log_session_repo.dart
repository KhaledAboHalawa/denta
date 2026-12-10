import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/features/log_session/domain/entities/log_session_params.dart';

abstract class LogSessionRepo {
  Future<Result<bool>> logSession(
    LogSessionParams params, {
    required bool completeCase,
    required bool referCase,
  });
}
