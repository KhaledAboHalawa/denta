part of 'request_case_cubit.dart';

sealed class RequestCaseEvent extends Equatable {
  const RequestCaseEvent();

  @override
  List<Object?> get props => [];

  T when<T>({
    required T Function() loadCaseTypes,
    required T Function(CaseTypeEntity value) selectCaseType,
    required T Function(String value) updateRequirements,
    required T Function(String value) addKeyword,
    required T Function(String value) removeKeyword,
    required T Function(String value) addQuestion,
    required T Function(String value) removeQuestion,
    required T Function(DateTime start, DateTime end) selectAvailability,
    required T Function(String value) updateClinicLocation,
    required T Function(String value) updateSupervisorName,
    required T Function(List<String> paths) addPhotos,
    required T Function(String path) removePhoto,
    required T Function() submit,
  }) {
    return switch (this) {
      RequestCaseLoadCaseTypesEvent() => loadCaseTypes(),
      RequestCaseSelectCaseTypeEvent event => selectCaseType(event.value),
      RequestCaseUpdateRequirementsEvent event => updateRequirements(
        event.value,
      ),
      RequestCaseAddKeywordEvent event => addKeyword(event.value),
      RequestCaseRemoveKeywordEvent event => removeKeyword(event.value),
      RequestCaseAddQuestionEvent event => addQuestion(event.value),
      RequestCaseRemoveQuestionEvent event => removeQuestion(event.value),
      RequestCaseSelectAvailabilityEvent event => selectAvailability(
        event.start,
        event.end,
      ),
      RequestCaseUpdateClinicLocationEvent event => updateClinicLocation(
        event.value,
      ),
      RequestCaseUpdateSupervisorNameEvent event => updateSupervisorName(
        event.value,
      ),
      RequestCaseAddPhotosEvent event => addPhotos(event.paths),
      RequestCaseRemovePhotoEvent event => removePhoto(event.path),
      RequestCaseSubmitEvent() => submit(),
    };
  }
}

class RequestCaseLoadCaseTypesEvent extends RequestCaseEvent {
  const RequestCaseLoadCaseTypesEvent();
}

class RequestCaseSelectCaseTypeEvent extends RequestCaseEvent {
  final CaseTypeEntity value;
  const RequestCaseSelectCaseTypeEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseUpdateRequirementsEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseUpdateRequirementsEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseAddKeywordEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseAddKeywordEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseRemoveKeywordEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseRemoveKeywordEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseAddQuestionEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseAddQuestionEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseRemoveQuestionEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseRemoveQuestionEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseSelectAvailabilityEvent extends RequestCaseEvent {
  final DateTime start;
  final DateTime end;
  const RequestCaseSelectAvailabilityEvent({
    required this.start,
    required this.end,
  });

  @override
  List<Object?> get props => [start, end];
}

class RequestCaseUpdateClinicLocationEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseUpdateClinicLocationEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseUpdateSupervisorNameEvent extends RequestCaseEvent {
  final String value;
  const RequestCaseUpdateSupervisorNameEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class RequestCaseAddPhotosEvent extends RequestCaseEvent {
  final List<String> paths;
  const RequestCaseAddPhotosEvent(this.paths);

  @override
  List<Object?> get props => [paths];
}

class RequestCaseRemovePhotoEvent extends RequestCaseEvent {
  final String path;
  const RequestCaseRemovePhotoEvent(this.path);

  @override
  List<Object?> get props => [path];
}

class RequestCaseSubmitEvent extends RequestCaseEvent {
  const RequestCaseSubmitEvent();
}
