import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/network/api_executer.dart';
import 'package:denta/features/request_case/data/models/case_request_model.dart';
import 'package:denta/features/request_case/data/models/case_type_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// NOTE: mock data until the backend contract is available. Assumed
/// endpoints: `GET /case-types` returning `{ "data": [{ "id", "name" }] }` and
/// `POST /student/case-requests` (multipart: `caseTypeId`, `requirements`,
/// `keywords`, `questions`, `availabilityStart`, `availabilityEnd`,
/// `clinicLocation`, `supervisorName`, `photos`). Keep every change here, in
/// this one file.
@lazySingleton
class RequestCaseDataSource {
  Future<Result<List<CaseTypeModel>>> getCaseTypes() async {
    return await executeApiCall<List<CaseTypeModel>>(
      apiCall: () async {
        await Future.delayed(const Duration(seconds: 2));
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: {'data': _mockCaseTypes},
          requestOptions: RequestOptions(),
        );
        // return await _dio.get<Map<String, dynamic>>('/case-types');
      },
      parser: (json) => (json['data'] as List? ?? [])
          .map((e) => CaseTypeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Future<Result<bool>> submitCaseRequest(CaseRequestModel params) async {
    return await executeApiCall<bool>(
      apiCall: () async {
        await Future.delayed(const Duration(seconds: 2));
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: null,
          requestOptions: RequestOptions(),
        );
        // return await _dio.post<Map<String, dynamic>>(
        //   '/student/case-requests',
        //   data: await params.toFormData(),
        // );
      },
      parser: (_) => true,
    );
  }
}

const List<Map<String, dynamic>> _mockCaseTypes = [
  {'id': '1', 'name': 'Root Canal Treatment'},
  {'id': '2', 'name': 'Composite Restoration'},
  {'id': '3', 'name': 'Complete Denture'},
  {'id': '4', 'name': 'Scaling & Polishing'},
  {'id': '5', 'name': 'Tooth Extraction'},
  {'id': '6', 'name': 'Dental Crown'},
];
