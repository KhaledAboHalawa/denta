import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_with_progress_entity.dart';
import 'package:denta/features/active_cases/domain/usecases/get_active_cases_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'active_cases_event.dart';
part 'active_cases_state.dart';

/// Not a singleton on purpose: the home tab loads a fresh list each time it
/// is built. Provide it with `BlocProvider(create: ...)`.
@injectable
class ActiveCasesCubit extends Cubit<ActiveCasesState> {
  final GetActiveCasesUseCase getActiveCasesUseCase;

  ActiveCasesCubit(this.getActiveCasesUseCase)
    : super(const ActiveCasesState.initial());

  void doIntent(ActiveCasesEvent event) {
    event.when(load: _load);
  }

  void _load() async {
    if (state.cases.isLoading) return;
    emit(state.copyWith(cases: const BaseState.loading()));
    final result = await getActiveCasesUseCase();
    if (isClosed) return;
    result.when(
      success: (list) => emit(state.copyWith(cases: BaseState.success(list))),
      error: (fail) =>
          emit(state.copyWith(cases: BaseState.error(fail.message))),
    );
  }
}
