import 'package:denta/core/config/base_response/result.dart';
import 'package:denta/core/network/api_executer.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../models/chat_message_model.dart';

/// NOTE: mock data until the backend contract is available. Assumed
/// endpoints:
/// - `GET /student/cases/{id}/messages` returning `{ "data": [message] }`
///   (see `ChatMessageModel.fromJson` for the message shape).
/// - `POST /student/cases/{id}/attachments` (multipart: `file`) returning
///   `{ "data": { "url" } }`.
/// Keep every change here, in this one file. Live messages do not go
/// through here, see `ChatRealtimeDataSource`.
@lazySingleton
class ChatRemoteDataSource {
  Future<Result<List<ChatMessageModel>>> getMessages(String caseId) async {
    return await executeApiCall<List<ChatMessageModel>>(
      apiCall: () async {
        await Future.delayed(const Duration(milliseconds: 800));
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: {'data': _mockMessages(caseId)},
          requestOptions: RequestOptions(),
        );
        // return await _dio.get<Map<String, dynamic>>(
        //   '/student/cases/$caseId/messages',
        // );
      },
      parser: (json) => (json['data'] as List)
          .map((e) => ChatMessageModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Uploads one file and returns the url it can be downloaded from.
  Future<Result<String>> uploadAttachment({
    required String caseId,
    required String path,
    required String name,
    void Function(double progress)? onProgress,
  }) async {
    return await executeApiCall<String>(
      apiCall: () async {
        for (var step = 1; step <= 10; step++) {
          await Future.delayed(const Duration(milliseconds: 150));
          onProgress?.call(step / 10);
        }
        return Response<Map<String, dynamic>>(
          statusCode: 200,
          data: {
            'data': {'url': 'https://denta/files/$name'},
          },
          requestOptions: RequestOptions(),
        );
        // final form = FormData.fromMap({
        //   'file': await MultipartFile.fromFile(path, filename: name),
        // });
        // return await _dio.post<Map<String, dynamic>>(
        //   '/student/cases/$caseId/attachments',
        //   data: form,
        //   onSendProgress: (sent, total) {
        //     if (total > 0) onProgress?.call(sent / total);
        //   },
        // );
      },
      parser: (json) => (json['data'] as Map<String, dynamic>)['url'] as String,
    );
  }
}

List<Map<String, dynamic>> _mockMessages(String caseId) {
  final start = DateTime.now().subtract(const Duration(minutes: 30));

  Map<String, dynamic> message(
    int number,
    int minutes,
    String text, {
    required bool mine,
  }) => {
    'id': '$caseId-m$number',
    'clientId': '$caseId-m$number',
    'text': text,
    'sentAt': start.add(Duration(minutes: minutes)).toUtc().toIso8601String(),
    'isMine': mine,
    'status': 'seen',
  };

  return [
    message(1, 0, 'Hey Doc! I received the appointment now', mine: false),
    message(
      2,
      0,
      "Hey Sara, I wanted to check how you're feeling before our session today.",
      mine: true,
    ),
    message(
      3,
      2,
      "I'm doing well, thank you. I still feel a little sensitivity in my "
      'tooth, especially when I drink something cold.',
      mine: false,
    ),
    message(
      4,
      5,
      'Has the sensitivity gotten worse since we last spoke, or is it about '
      'the same?',
      mine: true,
    ),
    message(
      5,
      8,
      "It's about the same. It only lasts a few seconds.",
      mine: false,
    ),
    message(
      6,
      9,
      "Got it, thank you for explaining. I'll make sure to discuss this "
      'further before we begin.',
      mine: true,
    ),
  ];
}
