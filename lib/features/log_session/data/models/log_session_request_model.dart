import 'package:dio/dio.dart';

class LogSessionRequestModel {
  final String caseId;
  final String note;
  final List<String> photoPaths;
  final DateTime? nextAppointment;
  final bool completeCase;
  final bool referCase;

  const LogSessionRequestModel({
    required this.caseId,
    required this.note,
    required this.photoPaths,
    required this.nextAppointment,
    required this.completeCase,
    required this.referCase,
  });

  Future<FormData> toFormData() async {
    final form = FormData.fromMap({
      'note': note,
      'completeCase': completeCase.toString(),
      'referCase': referCase.toString(),
      if (nextAppointment != null)
        'nextAppointment': nextAppointment!.toIso8601String(),
    });
    for (final path in photoPaths) {
      form.files.add(MapEntry('photos', await MultipartFile.fromFile(path)));
    }
    return form;
  }
}
