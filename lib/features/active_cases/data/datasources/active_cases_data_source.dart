import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/network/api_executer.dart';
import 'package:denta/features/active_cases/data/models/active_case_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// NOTE: mock data until the backend contract is available.
/// Assumed endpoint: `GET /student/active-cases` returning
/// `{ "data": [{ "id", "title", "patientName", "clinicName",
/// "nextAppointment" (ISO 8601), "currentVisit", "totalVisits" }] }`.
/// Keep every change here, in this one file.
@lazySingleton
class ActiveCasesDataSource {
  Future<Result<List<ActiveCaseModel>>> getActiveCases() async {
    return await executeApiCall<List<ActiveCaseModel>>(
      apiCall: () async {
        await Future.delayed(const Duration(seconds: 2));
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: {'data': _mockCases},
          requestOptions: RequestOptions(),
        );
        // return await _dio.get<Map<String, dynamic>>('/student/active-cases');
      },
      parser: (json) => (json['data'] as List? ?? [])
          .map((e) => ActiveCaseModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

// Return an empty list here to try the "no active cases" home states.
const List<Map<String, dynamic>> _mockCases = [
  {
    'id': '1',
    'title': 'Root Canal Treatment',
    'patientName': 'Salma Rashed',
    'clinicName': 'Alexandria Clinic',
    'nextAppointment': '2026-12-02T15:00:00',
    'currentVisit': 6,
    'totalVisits': 6,
  },
  {
    'id': '2',
    'title': 'Complete Denture',
    'patientName': 'Hassan Mostafa',
    'clinicName': 'Alexandria Clinic',
    'nextAppointment': '2026-12-05T11:30:00',
    'currentVisit': 2,
    'totalVisits': 5,
  },
  {
    'id': '3',
    'title': 'Composite Restoration',
    'patientName': 'Mona Adel',
    'clinicName': 'Alexandria Clinic',
    'nextAppointment': '2026-12-09T13:00:00',
    'currentVisit': 1,
    'totalVisits': 3,
  },
];
