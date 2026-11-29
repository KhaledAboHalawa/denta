import 'package:equatable/equatable.dart';

/// A case the student is currently treating. Plain data only: any
/// calculation belongs in a use case.
class ActiveCaseEntity extends Equatable {
  const ActiveCaseEntity({
    required this.id,
    required this.title,
    required this.patientName,
    required this.clinicName,
    required this.appointment,
    required this.currentVisit,
    required this.totalVisits,
  });

  final String id;
  final String title;
  final String patientName;
  final String clinicName;
  final DateTime appointment;
  final int currentVisit;
  final int totalVisits;

  @override
  List<Object?> get props => [
    id,
    title,
    patientName,
    clinicName,
    appointment,
    currentVisit,
    totalVisits,
  ];
}
