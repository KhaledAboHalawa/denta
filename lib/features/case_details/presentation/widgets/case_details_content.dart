import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/widgets/case_summary_card.dart';
import 'package:denta/core/widgets/underline_tab_bar.dart';
import 'package:denta/features/case_details/domain/entities/case_details_with_status_entity.dart';
import 'package:denta/features/case_details/presentation/cubit/case_details_cubit.dart';
import 'package:material_ui/material_ui.dart';

import 'log_session_footer.dart';
import 'message_patient_button.dart';
import 'next_appointment_card.dart';
import 'patient_report_tab.dart';
import 'sessions_timeline.dart';

class CaseDetailsContent extends StatelessWidget {
  const CaseDetailsContent({
    super.key,
    required this.data,
    required this.selectedTab,
    required this.onTabChanged,
    required this.onLogSession,
    required this.onOpenChat,
  });

  final CaseDetailsWithStatusEntity data;
  final CaseDetailsTab selectedTab;
  final ValueChanged<CaseDetailsTab> onTabChanged;
  final VoidCallback onLogSession;
  final VoidCallback onOpenChat;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final details = data.details;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CaseSummaryCard(
            caseTitle: details.title,
            patientName: details.patientName,
            currentVisit: details.currentVisit,
            totalVisits: details.totalVisits,
            progress: data.progress,
            patientTrailing: MessagePatientButton(onTap: onOpenChat),
          ),
          const SizedBox(height: 20),
          NextAppointmentCard(
            appointment: details.appointment,
            address: details.appointmentAddress,
          ),
          const SizedBox(height: 20),
          UnderlineTabBar(
            labels: [
              l10n.caseDetailsSessionsTab,
              l10n.caseDetailsPatientReportTab,
            ],
            selectedIndex: selectedTab.index,
            onChanged: (index) => onTabChanged(CaseDetailsTab.values[index]),
          ),
          const SizedBox(height: 24),
          switch (selectedTab) {
            CaseDetailsTab.sessions => SessionsTimeline(
              sessions: details.sessions,
            ),
            CaseDetailsTab.patientReport => PatientReportTab(
              photoUrls: details.casePhotoUrls,
              symptoms: details.symptoms,
            ),
          },
          const SizedBox(height: 32),
          LogSessionFooter(
            canLogSession: data.canLogSession,
            appointment: details.appointment,
            onLogSession: onLogSession,
          ),
        ],
      ),
    );
  }
}
