import 'package:dio/dio.dart';

class CaseRequestModel {
  final String caseTypeId;
  final String requirements;
  final List<String> keywords;
  final List<String> patientQuestions;
  final DateTime availabilityStart;
  final DateTime availabilityEnd;
  final String clinicLocation;
  final String supervisorName;
  final List<String> photoPaths;

  const CaseRequestModel({
    required this.caseTypeId,
    required this.requirements,
    required this.keywords,
    required this.patientQuestions,
    required this.availabilityStart,
    required this.availabilityEnd,
    required this.clinicLocation,
    required this.supervisorName,
    required this.photoPaths,
  });

  Future<FormData> toFormData() async {
    final form = FormData.fromMap({
      'caseTypeId': caseTypeId,
      'requirements': requirements,
      'availabilityStart': availabilityStart.toIso8601String(),
      'availabilityEnd': availabilityEnd.toIso8601String(),
      'clinicLocation': clinicLocation,
      'supervisorName': supervisorName,
    });
    for (final keyword in keywords) {
      form.fields.add(MapEntry('keywords', keyword));
    }
    for (final question in patientQuestions) {
      form.fields.add(MapEntry('questions', question));
    }
    for (final path in photoPaths) {
      form.files.add(MapEntry('photos', await MultipartFile.fromFile(path)));
    }
    return form;
  }
}
