import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/network/api_executer.dart';
import 'package:denta/features/log_session/data/models/log_session_request_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// NOTE: mock until the backend contract is available. Assumed endpoint:
/// `POST /student/cases/{caseId}/sessions` (multipart: `note`, `photos`,
/// `nextAppointment` (ISO 8601, optional), `completeCase`, `referCase`).
/// Keep every change here, in this one file.
@lazySingleton
class LogSessionDataSource {
  Future<Result<bool>> logSession(LogSessionRequestModel params) async {
    return await executeApiCall<bool>(
      apiCall: () async {
        await Future.delayed(const Duration(seconds: 2));
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: null,
          requestOptions: RequestOptions(),
        );
        // return await _dio.post<Map<String, dynamic>>(
        //   '/student/cases/${params.caseId}/sessions',
        //   data: await params.toFormData(),
        // );
      },
      parser: (_) => true,
    );
  }
}
