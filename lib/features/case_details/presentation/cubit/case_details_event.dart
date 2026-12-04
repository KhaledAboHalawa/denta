part of 'case_details_cubit.dart';

sealed class CaseDetailsEvent extends Equatable {
  const CaseDetailsEvent();

  @override
  List<Object?> get props => [];

  T when<T>({
    required T Function(String caseId) load,
    required T Function(CaseDetailsTab tab) selectTab,
  }) {
    return switch (this) {
      CaseDetailsLoadEvent event => load(event.caseId),
      CaseDetailsSelectTabEvent event => selectTab(event.tab),
    };
  }
}

class CaseDetailsLoadEvent extends CaseDetailsEvent {
  final String caseId;
  const CaseDetailsLoadEvent(this.caseId);

  @override
  List<Object?> get props => [caseId];
}

class CaseDetailsSelectTabEvent extends CaseDetailsEvent {
  final CaseDetailsTab tab;
  const CaseDetailsSelectTabEvent(this.tab);

  @override
  List<Object?> get props => [tab];
}
