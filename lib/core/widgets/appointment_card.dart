import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../utils/app_icons.dart';

/// Card with a calendar badge and two lines of text (the date and a note).
/// Pass [onTap] to make it open a date picker.
class AppointmentCard extends StatelessWidget {
  const AppointmentCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.errorText,
  });

  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colors.secondaryLight,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: errorText != null ? colors.error : colors.primaryActive,
                width: 0.8,
              ),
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
                      Text(title, style: context.text.labelDefault),
                      Text(
                        subtitle,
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
        ),
        if (errorText != null)
          Text(
            errorText!,
            style: context.text.captionDefault.copyWith(color: colors.error),
          ),
      ],
    );
  }
}
