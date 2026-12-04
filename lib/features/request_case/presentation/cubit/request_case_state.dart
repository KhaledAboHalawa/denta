part of 'request_case_cubit.dart';

class RequestCaseState extends Equatable {
  const RequestCaseState({
    required this.caseTypes,
    required this.submitResponse,
    this.params = const RequestCaseParams(),
    this.invalidFields = const {},
    this.showErrors = false,
  });

  const RequestCaseState.initial()
    : this(
        caseTypes: const BaseState.initial(),
        submitResponse: const BaseState.initial(),
      );

  final BaseState<List<CaseTypeEntity>> caseTypes;

  /// The form values.
  final RequestCaseParams params;

  /// Required fields that are missing or invalid, as of the last check.
  final Set<CaseRequestField> invalidFields;

  /// Turns on inline errors after a failed submit.
  final bool showErrors;

  /// Success here means the request was sent.
  final BaseState<bool> submitResponse;

  bool hasError(CaseRequestField field) =>
      showErrors && invalidFields.contains(field);

  RequestCaseState copyWith({
    BaseState<List<CaseTypeEntity>>? caseTypes,
    RequestCaseParams? params,
    Set<CaseRequestField>? invalidFields,
    bool? showErrors,
    BaseState<bool>? submitResponse,
  }) {
    return RequestCaseState(
      caseTypes: caseTypes ?? this.caseTypes,
      params: params ?? this.params,
      invalidFields: invalidFields ?? this.invalidFields,
      showErrors: showErrors ?? this.showErrors,
      submitResponse: submitResponse ?? this.submitResponse,
    );
  }

  @override
  List<Object?> get props => [
    caseTypes,
    params,
    invalidFields,
    showErrors,
    submitResponse,
  ];
}
