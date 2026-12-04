import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class NextAppointmentCard extends StatelessWidget {
  const NextAppointmentCard({
    super.key,
    required this.appointment,
    required this.address,
  });

  final DateTime appointment;
  final String address;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final locale = Localizations.localeOf(context).toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        Text(l10n.nextAppointmentTitle, style: context.text.heading3),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colors.secondaryLight,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.primaryActive, width: 0.8),
          ),
          child: Row(
            spacing: 12,
            children: [
              Container(
                padding: const EdgeInsets.all(9.318),
                decoration: BoxDecoration(
                  color: colors.primaryLight,
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  AppIcons.calendar,
                  width: 22.36,
                  height: 22.36,
                  colorFilter: ColorFilter.mode(
                    colors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 4,
                  children: [
                    Text(
                      DateFormat.MMMEd(locale).add_jm().format(appointment),
                      style: context.text.labelDefault,
                    ),
                    Text(
                      address,
                      style: context.text.captionDefault.copyWith(
                        color: colors.info,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
