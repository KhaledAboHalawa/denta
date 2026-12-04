import 'package:denta/features/case_details/data/models/case_session_model.dart';
import 'package:denta/features/case_details/data/models/symptom_answer_model.dart';
import 'package:denta/features/case_details/domain/entities/case_details_entity.dart';

class CaseDetailsModel {
  final String id;
  final String title;
  final String patientName;
  final int currentVisit;
  final int totalVisits;
  final DateTime nextAppointment;
  final String appointmentAddress;
  final List<String> casePhotoUrls;
  final List<SymptomAnswerModel> symptoms;
  final List<CaseSessionModel> sessions;

  const CaseDetailsModel({
    required this.id,
    required this.title,
    required this.patientName,
    required this.currentVisit,
    required this.totalVisits,
    required this.nextAppointment,
    required this.appointmentAddress,
    required this.casePhotoUrls,
    required this.symptoms,
    required this.sessions,
  });

  factory CaseDetailsModel.fromJson(Map<String, dynamic> json) =>
      CaseDetailsModel(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        patientName: json['patientName']?.toString() ?? '',
        currentVisit: (json['currentVisit'] as num?)?.toInt() ?? 0,
        totalVisits: (json['totalVisits'] as num?)?.toInt() ?? 0,
        nextAppointment:
            DateTime.tryParse(json['nextAppointment']?.toString() ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        appointmentAddress: json['appointmentAddress']?.toString() ?? '',
        casePhotoUrls: (json['casePhotos'] as List? ?? [])
            .map((e) => e.toString())
            .toList(),
        symptoms: (json['symptoms'] as List? ?? [])
            .map((e) => SymptomAnswerModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        sessions: (json['sessions'] as List? ?? [])
            .map((e) => CaseSessionModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  CaseDetailsEntity toEntity() => CaseDetailsEntity(
    id: id,
    title: title,
    patientName: patientName,
    currentVisit: currentVisit,
    totalVisits: totalVisits,
    appointment: nextAppointment,
    appointmentAddress: appointmentAddress,
    casePhotoUrls: casePhotoUrls,
    symptoms: symptoms.map((e) => e.toEntity()).toList(),
    sessions: sessions.map((e) => e.toEntity()).toList(),
  );
}
