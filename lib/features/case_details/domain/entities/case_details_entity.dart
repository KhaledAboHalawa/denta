import 'package:denta/features/case_details/domain/entities/case_session_entity.dart';
import 'package:denta/features/case_details/domain/entities/symptom_answer_entity.dart';
import 'package:equatable/equatable.dart';

/// Everything the case details screen shows about a case. Plain data only:
/// progress and whether a session can be logged come from
/// `GetCaseDetailsUseCase`.
class CaseDetailsEntity extends Equatable {
  const CaseDetailsEntity({
    required this.id,
    required this.title,
    required this.patientName,
    required this.currentVisit,
    required this.totalVisits,
    required this.appointment,
    required this.appointmentAddress,
    required this.casePhotoUrls,
    required this.symptoms,
    required this.sessions,
  });

  final String id;
  final String title;
  final String patientName;
  final int currentVisit;
  final int totalVisits;
  final DateTime appointment;
  final String appointmentAddress;
  final List<String> casePhotoUrls;
  final List<SymptomAnswerEntity> symptoms;
  final List<CaseSessionEntity> sessions;

  CaseDetailsEntity copyWith({List<CaseSessionEntity>? sessions}) {
    return CaseDetailsEntity(
      id: id,
      title: title,
      patientName: patientName,
      currentVisit: currentVisit,
      totalVisits: totalVisits,
      appointment: appointment,
      appointmentAddress: appointmentAddress,
      casePhotoUrls: casePhotoUrls,
      symptoms: symptoms,
      sessions: sessions ?? this.sessions,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    patientName,
    currentVisit,
    totalVisits,
    appointment,
    appointmentAddress,
    casePhotoUrls,
    symptoms,
    sessions,
  ];
}
