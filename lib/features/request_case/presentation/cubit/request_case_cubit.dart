import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/features/request_case/domain/entities/case_request_field.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:denta/features/request_case/domain/entities/request_case_params.dart';
import 'package:denta/features/request_case/domain/usecases/add_case_photos_use_case.dart';
import 'package:denta/features/request_case/domain/usecases/add_keyword_use_case.dart';
import 'package:denta/features/request_case/domain/usecases/add_patient_question_use_case.dart';
import 'package:denta/features/request_case/domain/usecases/get_case_types_use_case.dart';
import 'package:denta/features/request_case/domain/usecases/submit_case_request_use_case.dart';
import 'package:denta/features/request_case/domain/usecases/validate_case_request_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'request_case_event.dart';
part 'request_case_state.dart';

/// Not a singleton on purpose: the request form should start clean every
/// time it is opened. Provide it with `BlocProvider(create: ...)`.
@injectable
class RequestCaseCubit extends Cubit<RequestCaseState> {
  final GetCaseTypesUseCase getCaseTypesUseCase;
  final AddKeywordUseCase addKeywordUseCase;
  final AddPatientQuestionUseCase addPatientQuestionUseCase;
  final AddCasePhotosUseCase addCasePhotosUseCase;
  final ValidateCaseRequestUseCase validateCaseRequestUseCase;
  final SubmitCaseRequestUseCase submitCaseRequestUseCase;

  RequestCaseCubit(
    this.getCaseTypesUseCase,
    this.addKeywordUseCase,
    this.addPatientQuestionUseCase,
    this.addCasePhotosUseCase,
    this.validateCaseRequestUseCase,
    this.submitCaseRequestUseCase,
  ) : super(const RequestCaseState.initial());

  void doIntent(RequestCaseEvent event) {
    event.when(
      loadCaseTypes: _loadCaseTypes,
      selectCaseType: _selectCaseType,
      updateRequirements: _updateRequirements,
      addKeyword: _addKeyword,
      removeKeyword: _removeKeyword,
      addQuestion: _addQuestion,
      removeQuestion: _removeQuestion,
      selectAvailability: _selectAvailability,
      updateClinicLocation: _updateClinicLocation,
      updateSupervisorName: _updateSupervisorName,
      addPhotos: _addPhotos,
      removePhoto: _removePhoto,
      submit: _submit,
    );
  }

  void _loadCaseTypes() async {
    if (state.caseTypes.isLoading) return;
    emit(state.copyWith(caseTypes: const BaseState.loading()));
    final result = await getCaseTypesUseCase();
    if (isClosed) return;
    result.when(
      success: (list) =>
          emit(state.copyWith(caseTypes: BaseState.success(list))),
      error: (fail) =>
          emit(state.copyWith(caseTypes: BaseState.error(fail.message))),
    );
  }

  void _selectCaseType(CaseTypeEntity value) =>
      _setParams(state.params.copyWith(caseType: value));

  void _updateRequirements(String value) =>
      _setParams(state.params.copyWith(requirements: value));

  void _addKeyword(String value) => _setParams(
    state.params.copyWith(
      keywords: addKeywordUseCase(state.params.keywords, value),
    ),
  );

  void _removeKeyword(String value) => _setParams(
    state.params.copyWith(
      keywords: state.params.keywords.where((item) => item != value).toList(),
    ),
  );

  void _addQuestion(String value) => _setParams(
    state.params.copyWith(
      patientQuestions: addPatientQuestionUseCase(
        state.params.patientQuestions,
        value,
      ),
    ),
  );

  void _removeQuestion(String value) => _setParams(
    state.params.copyWith(
      patientQuestions: state.params.patientQuestions
          .where((item) => item != value)
          .toList(),
    ),
  );

  void _selectAvailability(DateTime start, DateTime end) => _setParams(
    state.params.copyWith(availabilityStart: start, availabilityEnd: end),
  );

  void _updateClinicLocation(String value) =>
      _setParams(state.params.copyWith(clinicLocation: value));

  void _updateSupervisorName(String value) =>
      _setParams(state.params.copyWith(supervisorName: value));

  void _addPhotos(List<String> paths) => _setParams(
    state.params.copyWith(
      photoPaths: addCasePhotosUseCase(state.params.photoPaths, paths),
    ),
  );

  void _removePhoto(String path) => _setParams(
    state.params.copyWith(
      photoPaths: state.params.photoPaths
          .where((item) => item != path)
          .toList(),
    ),
  );

  /// Once errors are showing they update live as the form is corrected.
  void _setParams(RequestCaseParams params) => emit(
    state.copyWith(
      params: params,
      invalidFields: state.showErrors
          ? validateCaseRequestUseCase(params)
          : null,
    ),
  );

  void _submit() async {
    if (state.submitResponse.isLoading) return;
    final invalidFields = validateCaseRequestUseCase(state.params);
    if (invalidFields.isNotEmpty) {
      emit(state.copyWith(showErrors: true, invalidFields: invalidFields));
      return;
    }
    emit(state.copyWith(submitResponse: const BaseState.loading()));
    final result = await submitCaseRequestUseCase(state.params);
    if (isClosed) return;
    result.when(
      success: (_) =>
          emit(state.copyWith(submitResponse: const BaseState.success(true))),
      error: (fail) =>
          emit(state.copyWith(submitResponse: BaseState.error(fail.message))),
    );
  }
}
