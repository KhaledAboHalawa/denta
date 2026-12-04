import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/network/api_executer.dart';
import 'package:denta/features/case_details/data/models/case_details_model.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

/// NOTE: mock data until the backend contract is available. Assumed
/// endpoint: `GET /student/cases/{id}` returning `{ "data": { "id", "title",
/// "patientName", "currentVisit", "totalVisits", "nextAppointment" (ISO
/// 8601), "appointmentAddress", "casePhotos": [url], "symptoms":
/// [{ "question", "answer" }], "sessions": [{ "id", "number", "date" (ISO
/// 8601), "status": "completed" | "scheduled", "note", "photos": [url] }] } }`.
/// Keep every change here, in this one file.
@lazySingleton
class CaseDetailsDataSource {
  Future<Result<CaseDetailsModel>> getCaseDetails(String caseId) async {
    return await executeApiCall<CaseDetailsModel>(
      apiCall: () async {
        await Future.delayed(const Duration(seconds: 2));
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: {'data': _mockCase},
          requestOptions: RequestOptions(),
        );
        // return await _dio.get<Map<String, dynamic>>('/student/cases/$caseId');
      },
      parser: (json) =>
          CaseDetailsModel.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
}

const Map<String, dynamic> _mockCase = {
  'id': '1',
  'title': 'Root Canal Treatment',
  'patientName': 'Salma Rashed',
  'currentVisit': 4,
  'totalVisits': 6,
  'nextAppointment': '2026-12-12T15:00:00',
  'appointmentAddress': 'Mohmed Saad st. - Building C',
  'casePhotos': [
    'https://picsum.photos/id/1011/600/700',
    'https://picsum.photos/id/1025/600/400',
    'https://picsum.photos/id/1035/600/400',
  ],
  'symptoms': [
    {
      'question': 'What best describes your tooth pain?',
      'answer': 'Dull, constant pain',
    },
    {
      'question': 'When do you experience pain?',
      'answer': 'Without any obvious reason',
    },
    {
      'question': 'Does the pain continue after you stop eating?',
      'answer': 'Yes, for more than 30 seconds',
    },
    {
      'question': 'Have you noticed swelling around the affected tooth?',
      'answer': 'Yes',
    },
  ],
  'sessions': [
    {
      'id': '3',
      'number': 3,
      'date': '2026-12-12T15:00:00',
      'status': 'scheduled',
      'note': '',
      'photos': <String>[],
    },
    {
      'id': '2',
      'number': 2,
      'date': '2026-11-27T15:00:00',
      'status': 'completed',
      'note': 'Cleaned and shaped the canal, placed temporary filling',
      'photos': [
        'https://picsum.photos/id/1043/400/240',
        'https://picsum.photos/id/1050/400/240',
      ],
    },
    {
      'id': '1',
      'number': 1,
      'date': '2026-11-20T15:00:00',
      'status': 'completed',
      'note': 'Initial examination and x-ray, started access opening',
      'photos': <String>[],
    },
  ],
};
