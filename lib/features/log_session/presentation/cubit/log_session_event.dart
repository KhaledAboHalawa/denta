part of 'log_session_cubit.dart';

sealed class LogSessionEvent extends Equatable {
  const LogSessionEvent();

  @override
  List<Object?> get props => [];

  T when<T>({
    required T Function(String caseId, int currentVisit, int totalVisits)
    started,
    required T Function(String value) updateNote,
    required T Function(List<String> paths) addPhotos,
    required T Function(String path) removePhoto,
    required T Function(DateTime value) selectNextAppointment,
    required T Function(bool value) toggleExtraVisit,
    required T Function(bool referCase) submit,
  }) {
    return switch (this) {
      LogSessionStartedEvent event => started(
        event.caseId,
        event.currentVisit,
        event.totalVisits,
      ),
      LogSessionUpdateNoteEvent event => updateNote(event.value),
      LogSessionAddPhotosEvent event => addPhotos(event.paths),
      LogSessionRemovePhotoEvent event => removePhoto(event.path),
      LogSessionSelectNextAppointmentEvent event => selectNextAppointment(
        event.value,
      ),
      LogSessionToggleExtraVisitEvent event => toggleExtraVisit(event.value),
      LogSessionSubmitEvent event => submit(event.referCase),
    };
  }
}

class LogSessionStartedEvent extends LogSessionEvent {
  final String caseId;
  final int currentVisit;
  final int totalVisits;
  const LogSessionStartedEvent({
    required this.caseId,
    required this.currentVisit,
    required this.totalVisits,
  });

  @override
  List<Object?> get props => [caseId, currentVisit, totalVisits];
}

class LogSessionUpdateNoteEvent extends LogSessionEvent {
  final String value;
  const LogSessionUpdateNoteEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class LogSessionAddPhotosEvent extends LogSessionEvent {
  final List<String> paths;
  const LogSessionAddPhotosEvent(this.paths);

  @override
  List<Object?> get props => [paths];
}

class LogSessionRemovePhotoEvent extends LogSessionEvent {
  final String path;
  const LogSessionRemovePhotoEvent(this.path);

  @override
  List<Object?> get props => [path];
}

class LogSessionSelectNextAppointmentEvent extends LogSessionEvent {
  final DateTime value;
  const LogSessionSelectNextAppointmentEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class LogSessionToggleExtraVisitEvent extends LogSessionEvent {
  final bool value;
  const LogSessionToggleExtraVisitEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class LogSessionSubmitEvent extends LogSessionEvent {
  /// Complete the case and ask the patient to consent to a referral.
  final bool referCase;
  const LogSessionSubmitEvent({this.referCase = false});

  @override
  List<Object?> get props => [referCase];
}
