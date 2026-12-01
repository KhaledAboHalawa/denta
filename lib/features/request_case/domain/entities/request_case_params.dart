import 'package:denta/features/request_case/data/models/case_request_model.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:equatable/equatable.dart';

/// A case request as the form fills it in. Data only: it doubles as the
/// form's working copy in the cubit state, so every value can be empty. The
/// rules (validation, limits, clean-up) live in the use cases.
class RequestCaseParams extends Equatable {
  const RequestCaseParams({
    this.caseType,
    this.requirements = '',
    this.keywords = const [],
    this.patientQuestions = const [],
    this.availabilityStart,
    this.availabilityEnd,
    this.clinicLocation = '',
    this.supervisorName = '',
    this.photoPaths = const [],
  });

  final CaseTypeEntity? caseType;
  final String requirements;
  final List<String> keywords;
  final List<String> patientQuestions;
  final DateTime? availabilityStart;
  final DateTime? availabilityEnd;
  final String clinicLocation;
  final String supervisorName;
  final List<String> photoPaths;

  RequestCaseParams copyWith({
    CaseTypeEntity? caseType,
    String? requirements,
    List<String>? keywords,
    List<String>? patientQuestions,
    DateTime? availabilityStart,
    DateTime? availabilityEnd,
    String? clinicLocation,
    String? supervisorName,
    List<String>? photoPaths,
  }) {
    return RequestCaseParams(
      caseType: caseType ?? this.caseType,
      requirements: requirements ?? this.requirements,
      keywords: keywords ?? this.keywords,
      patientQuestions: patientQuestions ?? this.patientQuestions,
      availabilityStart: availabilityStart ?? this.availabilityStart,
      availabilityEnd: availabilityEnd ?? this.availabilityEnd,
      clinicLocation: clinicLocation ?? this.clinicLocation,
      supervisorName: supervisorName ?? this.supervisorName,
      photoPaths: photoPaths ?? this.photoPaths,
    );
  }

  /// Only call after `ValidateCaseRequestUseCase` found nothing invalid.
  CaseRequestModel toModel() {
    return CaseRequestModel(
      caseTypeId: caseType!.id,
      requirements: requirements,
      keywords: keywords,
      patientQuestions: patientQuestions,
      availabilityStart: availabilityStart!,
      availabilityEnd: availabilityEnd!,
      clinicLocation: clinicLocation,
      supervisorName: supervisorName,
      photoPaths: photoPaths,
    );
  }

  @override
  List<Object?> get props => [
    caseType,
    requirements,
    keywords,
    patientQuestions,
    availabilityStart,
    availabilityEnd,
    clinicLocation,
    supervisorName,
    photoPaths,
  ];
}
