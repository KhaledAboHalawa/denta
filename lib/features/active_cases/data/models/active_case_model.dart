import 'package:denta/features/active_cases/domain/entities/active_case_entity.dart';

class ActiveCaseModel {
  final String id;
  final String title;
  final String patientName;
  final String clinicName;
  final DateTime nextAppointment;
  final int currentVisit;
  final int totalVisits;

  const ActiveCaseModel({
    required this.id,
    required this.title,
    required this.patientName,
    required this.clinicName,
    required this.nextAppointment,
    required this.currentVisit,
    required this.totalVisits,
  });

  factory ActiveCaseModel.fromJson(Map<String, dynamic> json) =>
      ActiveCaseModel(
        id: json['id']?.toString() ?? '',
        title: json['title']?.toString() ?? '',
        patientName: json['patientName']?.toString() ?? '',
        clinicName: json['clinicName']?.toString() ?? '',
        nextAppointment:
            DateTime.tryParse(json['nextAppointment']?.toString() ?? '') ??
            DateTime.fromMillisecondsSinceEpoch(0),
        currentVisit: (json['currentVisit'] as num?)?.toInt() ?? 0,
        totalVisits: (json['totalVisits'] as num?)?.toInt() ?? 0,
      );

  ActiveCaseEntity toEntity() => ActiveCaseEntity(
    id: id,
    title: title,
    patientName: patientName,
    clinicName: clinicName,
    appointment: nextAppointment,
    currentVisit: currentVisit,
    totalVisits: totalVisits,
  );
}
