part of 'log_session_cubit.dart';

class LogSessionState extends Equatable {
  const LogSessionState({
    required this.submitResponse,
    this.params = const LogSessionParams(),
    this.currentVisit = 0,
    this.totalVisits = 0,
    this.isFinalVisit = false,
    this.needsNextAppointment = true,
    this.invalidFields = const {},
    this.showErrors = false,
  });

  const LogSessionState.initial()
    : this(submitResponse: const BaseState.initial());

  /// The form values.
  final LogSessionParams params;
  final int currentVisit;
  final int totalVisits;

  /// The case's last planned visit.
  final bool isFinalVisit;

  /// Whether the form asks for the next appointment right now.
  final bool needsNextAppointment;

  /// Required fields that are missing or invalid, as of the last check.
  final Set<LogSessionField> invalidFields;

  /// Turns on inline errors after a failed submit.
  final bool showErrors;

  /// Success here means the session was saved.
  final BaseState<bool> submitResponse;

  bool hasError(LogSessionField field) =>
      showErrors && invalidFields.contains(field);

  LogSessionState copyWith({
    LogSessionParams? params,
    int? currentVisit,
    int? totalVisits,
    bool? isFinalVisit,
    bool? needsNextAppointment,
    Set<LogSessionField>? invalidFields,
    bool? showErrors,
    BaseState<bool>? submitResponse,
  }) {
    return LogSessionState(
      params: params ?? this.params,
      currentVisit: currentVisit ?? this.currentVisit,
      totalVisits: totalVisits ?? this.totalVisits,
      isFinalVisit: isFinalVisit ?? this.isFinalVisit,
      needsNextAppointment: needsNextAppointment ?? this.needsNextAppointment,
      invalidFields: invalidFields ?? this.invalidFields,
      showErrors: showErrors ?? this.showErrors,
      submitResponse: submitResponse ?? this.submitResponse,
    );
  }

  @override
  List<Object?> get props => [
    params,
    currentVisit,
    totalVisits,
    isFinalVisit,
    needsNextAppointment,
    invalidFields,
    showErrors,
    submitResponse,
  ];
}
