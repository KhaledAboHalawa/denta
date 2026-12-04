part of 'case_details_cubit.dart';

/// The two tabs of the case details screen.
enum CaseDetailsTab { sessions, patientReport }

class CaseDetailsState extends Equatable {
  const CaseDetailsState({
    required this.details,
    this.selectedTab = CaseDetailsTab.sessions,
  });

  const CaseDetailsState.initial() : this(details: const BaseState.initial());

  final BaseState<CaseDetailsWithStatusEntity> details;
  final CaseDetailsTab selectedTab;

  CaseDetailsState copyWith({
    BaseState<CaseDetailsWithStatusEntity>? details,
    CaseDetailsTab? selectedTab,
  }) {
    return CaseDetailsState(
      details: details ?? this.details,
      selectedTab: selectedTab ?? this.selectedTab,
    );
  }

  @override
  List<Object?> get props => [details, selectedTab];
}
