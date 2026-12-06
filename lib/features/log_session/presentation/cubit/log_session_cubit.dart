import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/features/log_session/domain/entities/log_session_field.dart';
import 'package:denta/features/log_session/domain/entities/log_session_outcome.dart';
import 'package:denta/features/log_session/domain/entities/log_session_params.dart';
import 'package:denta/features/log_session/domain/usecases/log_session_rules_use_case.dart';
import 'package:denta/features/log_session/domain/usecases/submit_log_session_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'log_session_event.dart';
part 'log_session_state.dart';

/// Not a singleton on purpose: every session starts a clean form. Provide it
/// with `BlocProvider(create: ...)`.
@injectable
class LogSessionCubit extends Cubit<LogSessionState> {
  final LogSessionRulesUseCase logSessionRulesUseCase;
  final SubmitLogSessionUseCase submitLogSessionUseCase;

  LogSessionCubit(this.logSessionRulesUseCase, this.submitLogSessionUseCase)
    : super(const LogSessionState.initial());

  void doIntent(LogSessionEvent event) {
    event.when(
      started: _started,
      updateNote: _updateNote,
      addPhotos: _addPhotos,
      removePhoto: _removePhoto,
      selectNextAppointment: _selectNextAppointment,
      toggleExtraVisit: _toggleExtraVisit,
      submit: _submit,
    );
  }

  void _started(String caseId, int currentVisit, int totalVisits) {
    final isFinalVisit = logSessionRulesUseCase.isFinalVisit(
      currentVisit: currentVisit,
      totalVisits: totalVisits,
    );
    emit(
      state.copyWith(
        params: LogSessionParams(caseId: caseId),
        currentVisit: currentVisit,
        totalVisits: totalVisits,
        isFinalVisit: isFinalVisit,
        needsNextAppointment: logSessionRulesUseCase.needsNextAppointment(
          isFinalVisit: isFinalVisit,
          extraVisitNeeded: false,
        ),
      ),
    );
  }

  void _updateNote(String value) =>
      _setParams(state.params.copyWith(note: value));

  void _addPhotos(List<String> paths) => _setParams(
    state.params.copyWith(
      photoPaths: logSessionRulesUseCase.addPhotos(
        state.params.photoPaths,
        paths,
      ),
    ),
  );

  void _removePhoto(String path) => _setParams(
    state.params.copyWith(
      photoPaths: state.params.photoPaths
          .where((item) => item != path)
          .toList(),
    ),
  );

  void _selectNextAppointment(DateTime value) =>
      _setParams(state.params.copyWith(nextAppointment: value));

  void _toggleExtraVisit(bool value) => _setParams(
    state.params.copyWith(extraVisitNeeded: value),
    needsNextAppointment: logSessionRulesUseCase.needsNextAppointment(
      isFinalVisit: state.isFinalVisit,
      extraVisitNeeded: value,
    ),
  );

  /// Once errors are showing they update live as the form is corrected.
  void _setParams(LogSessionParams params, {bool? needsNextAppointment}) {
    final next = state.copyWith(
      params: params,
      needsNextAppointment: needsNextAppointment,
    );
    emit(
      state.showErrors
          ? next.copyWith(
              invalidFields: logSessionRulesUseCase.validate(
                params,
                isFinalVisit: state.isFinalVisit,
              ),
            )
          : next,
    );
  }

  void _submit(bool referCase) async {
    if (state.submitResponse.isLoading) return;
    final invalidFields = logSessionRulesUseCase.validate(
      state.params,
      isFinalVisit: state.isFinalVisit,
    );
    if (invalidFields.isNotEmpty) {
      emit(state.copyWith(showErrors: true, invalidFields: invalidFields));
      return;
    }
    emit(
      state.copyWith(
        submitResponse: const BaseState.loading(),
        submittingReferral: referCase,
      ),
    );
    final result = await submitLogSessionUseCase(
      state.params,
      isFinalVisit: state.isFinalVisit,
      referCase: referCase,
    );
    if (isClosed) return;
    result.when(
      success: (outcome) =>
          emit(state.copyWith(submitResponse: BaseState.success(outcome))),
      error: (fail) =>
          emit(state.copyWith(submitResponse: BaseState.error(fail.message))),
    );
  }
}
