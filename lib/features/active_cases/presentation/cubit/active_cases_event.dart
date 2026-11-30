part of 'active_cases_cubit.dart';

sealed class ActiveCasesEvent extends Equatable {
  const ActiveCasesEvent();

  @override
  List<Object?> get props => [];

  T when<T>({required T Function() load}) {
    return switch (this) {
      ActiveCasesLoadEvent() => load(),
    };
  }
}

class ActiveCasesLoadEvent extends ActiveCasesEvent {
  const ActiveCasesLoadEvent();
}
