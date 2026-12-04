import 'package:denta/features/case_details/domain/entities/case_details_entity.dart';
import 'package:denta/features/case_details/domain/entities/case_details_with_status_entity.dart';
import 'package:denta/features/case_details/domain/entities/case_session_entity.dart';
import 'package:denta/features/case_details/domain/entities/case_session_status.dart';
import 'package:denta/features/case_details/domain/entities/symptom_answer_entity.dart';

/// Fake data that the screen is drawn with, under the skeleton, while the
/// real case loads.
final caseDetailsPlaceholder = CaseDetailsWithStatusEntity(
  details: CaseDetailsEntity(
    id: '',
    title: 'Root Canal Treatment',
    patientName: 'Salma Rashed',
    currentVisit: 4,
    totalVisits: 6,
    appointment: DateTime(2026, 1, 1, 15),
    appointmentAddress: 'Mohmed Saad st. - Building C',
    casePhotoUrls: const [],
    symptoms: const [
      SymptomAnswerEntity(
        question: 'What best describes your tooth pain?',
        answer: 'Dull, constant pain',
      ),
    ],
    sessions: [
      for (var number = 3; number >= 1; number--)
        CaseSessionEntity(
          id: '$number',
          number: number,
          date: DateTime(2026, 1, number),
          status: CaseSessionStatus.completed,
          note: 'Cleaned and shaped the canal, placed temporary filling',
          photoUrls: const [],
        ),
    ],
  ),
  progress: 0.66,
  canLogSession: false,
);
