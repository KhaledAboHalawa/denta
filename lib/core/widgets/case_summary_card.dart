import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Gradient card that summarizes a case: label and visit badge, title,
/// patient, and progress. Used on Home (with a details row and an action)
/// and at the top of the case details screen (with a message button).
class CaseSummaryCard extends StatelessWidget {
  const CaseSummaryCard({
    super.key,
    required this.caseTitle,
    required this.patientName,
    required this.currentVisit,
    required this.totalVisits,
    required this.progress,
    this.patientTrailing,
    this.details,
    this.action,
  }) : assert(progress >= 0 && progress <= 1);

  final String caseTitle;
  final String patientName;
  final int currentVisit;
  final int totalVisits;

  /// Case progress from 0.0 to 1.0.
  final double progress;

  /// Shown right after the patient line (the message button).
  final Widget? patientTrailing;

  /// Shown between the patient line and the progress (clinic and date).
  final Widget? details;

  /// Shown under the progress (the "Log Session" button).
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final captionOnDark = context.text.captionDefault.copyWith(
      color: colors.secondary,
    );
    final captionWhite = context.text.captionDefault.copyWith(
      color: colors.white,
    );

    return Container(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        gradient: colors.dentaGradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.35),
            offset: const Offset(0, 3),
            blurRadius: 7,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  l10n.currentActiveCase,
                  style: captionOnDark,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              Skeleton.leaf(
                child: Container(
                  height: 25,
                  padding: const EdgeInsetsDirectional.symmetric(
                    horizontal: 10,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.glassLight.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    l10n.visitProgress(currentVisit, totalVisits),
                    style: captionWhite,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            caseTitle,
            style: context.text.heading2.copyWith(color: colors.white),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  l10n.patientLabel(patientName),
                  style: captionOnDark,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (patientTrailing != null) ...[
                const SizedBox(width: 8),
                patientTrailing!,
              ],
            ],
          ),
          if (details != null) ...[const SizedBox(height: 16), details!],
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.caseProgress, style: captionOnDark),
              Text(
                NumberFormat.percentPattern(locale).format(progress),
                style: captionOnDark,
              ),
            ],
          ),
          const SizedBox(height: 8),
          _ProgressBar(progress: progress, color: colors.white),
          if (action != null) ...[const SizedBox(height: 20), action!],
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  const _ProgressBar({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    const radius = 3.726;
    return Container(
      height: 8,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: progress,
        heightFactor: 7.452 / 8,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
      ),
    );
  }
}
