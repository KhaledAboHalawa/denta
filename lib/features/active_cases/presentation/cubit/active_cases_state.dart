part of 'active_cases_cubit.dart';

class ActiveCasesState extends Equatable {
  const ActiveCasesState({required this.cases});

  const ActiveCasesState.initial() : this(cases: const BaseState.initial());

  final BaseState<List<ActiveCaseWithProgressEntity>> cases;

  ActiveCasesState copyWith({
    BaseState<List<ActiveCaseWithProgressEntity>>? cases,
  }) => ActiveCasesState(cases: cases ?? this.cases);

  @override
  List<Object?> get props => [cases];
}
