import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/widgets/custom_button.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// "Log Session" button. Until the appointment time passes it is disabled
/// and a note says when it becomes available.
class LogSessionFooter extends StatelessWidget {
  const LogSessionFooter({
    super.key,
    required this.canLogSession,
    required this.appointment,
    required this.onLogSession,
  });

  final bool canLogSession;
  final DateTime appointment;
  final VoidCallback onLogSession;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    return Column(
      spacing: 8,
      children: [
        if (!canLogSession)
          Text(
            l10n.logSessionAvailableAfter(
              DateFormat.MMMEd(locale).add_jm().format(appointment),
            ),
            textAlign: TextAlign.center,
            style: context.text.captionDefault.copyWith(
              color: context.appColors.info,
            ),
          ),
        CustomButton(
          isLoading: false,
          height: 56,
          title: l10n.logSession,
          onPressed: canLogSession ? onLogSession : null,
        ),
      ],
    );
  }
}
