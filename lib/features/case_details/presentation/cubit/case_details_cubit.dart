import 'package:denta/core/config/base_state/base_state.dart';
import 'package:denta/features/case_details/domain/entities/case_details_with_status_entity.dart';
import 'package:denta/features/case_details/domain/usecases/get_case_details_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

part 'case_details_event.dart';
part 'case_details_state.dart';

/// Not a singleton on purpose: each opened case loads its own details.
/// Provide it with `BlocProvider(create: ...)`.
@injectable
class CaseDetailsCubit extends Cubit<CaseDetailsState> {
  final GetCaseDetailsUseCase getCaseDetailsUseCase;

  CaseDetailsCubit(this.getCaseDetailsUseCase)
    : super(const CaseDetailsState.initial());

  void doIntent(CaseDetailsEvent event) {
    event.when(load: _load, selectTab: _selectTab);
  }

  void _load(String caseId) async {
    if (state.details.isLoading) return;
    emit(state.copyWith(details: const BaseState.loading()));
    final result = await getCaseDetailsUseCase(caseId);
    if (isClosed) return;
    result.when(
      success: (data) =>
          emit(state.copyWith(details: BaseState.success(data))),
      error: (fail) =>
          emit(state.copyWith(details: BaseState.error(fail.message))),
    );
  }

  void _selectTab(CaseDetailsTab tab) =>
      emit(state.copyWith(selectedTab: tab));
}
