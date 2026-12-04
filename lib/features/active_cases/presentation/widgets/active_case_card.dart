import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/app_icons.dart';
import '../../../../core/widgets/case_summary_card.dart';
import '../../../../core/widgets/custom_button.dart';

/// Home card that summarizes the student's current active case.
///
/// The summary itself is [CaseSummaryCard], shared with the case details
/// screen; this adds the clinic and date row, the "Log Session" button and
/// the tap to open the case.
class ActiveCaseCard extends StatelessWidget {
  const ActiveCaseCard({
    super.key,
    required this.caseTitle,
    required this.patientName,
    required this.clinicName,
    required this.appointment,
    required this.currentVisit,
    required this.totalVisits,
    required this.progress,
    required this.onLogSession,
    this.onTap,
  }) : assert(progress >= 0 && progress <= 1);
  const ActiveCaseCard.dummy({
    super.key,
    this.caseTitle = 'Root Canal Treatment',
    this.patientName = 'Salma Rashed',
    this.clinicName = 'Alexandria Clinic',
    required this.appointment,
    this.currentVisit = 4,
    this.totalVisits = 6,
    this.progress = 1,
    this.onLogSession,
    this.onTap,
  });
  final String caseTitle;
  final String patientName;
  final String clinicName;
  final DateTime appointment;
  final int currentVisit;
  final int totalVisits;

  /// Case progress from 0.0 to 1.0.
  final double progress;
  final VoidCallback? onLogSession;

  /// Opens the case details.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final captionWhite = context.text.captionDefault.copyWith(
      color: colors.white,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: GestureDetector(
        onTap: onTap,
        child: CaseSummaryCard(
          caseTitle: caseTitle,
          patientName: patientName,
          currentVisit: currentVisit,
          totalVisits: totalVisits,
          progress: progress,
          details: Wrap(
            spacing: 12,
            runSpacing: 4,
            children: [
              _IconLabel(
                icon: AppIcons.mapPin,
                label: clinicName,
                style: captionWhite,
              ),
              _IconLabel(
                icon: AppIcons.calendarRange,
                label: DateFormat.MMMEd(locale).add_jm().format(appointment),
                style: captionWhite,
              ),
            ],
          ),
          action: CustomButton(
            isLoading: false,
            title: l10n.logSession,
            onPressed: onLogSession,
            backgroundColor: colors.white,
            foregroundColor: colors.primary,
            height: 56,
          ),
        ),
      ),
    );
  }
}

class _IconLabel extends StatelessWidget {
  const _IconLabel({
    required this.icon,
    required this.label,
    required this.style,
  });

  final String icon;
  final String label;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        SvgPicture.asset(icon, width: 16, height: 16),
        Flexible(child: Text(label, style: style)),
      ],
    );
  }
}
