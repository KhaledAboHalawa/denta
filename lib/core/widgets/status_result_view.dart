import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'custom_button.dart';
import 'custom_text_button.dart';

/// Body of a confirmation screen: an icon on a gradient badge, a title, a
/// message, a main button and a text button under it.
class StatusResultView extends StatelessWidget {
  const StatusResultView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.primaryLabel,
    required this.onPrimary,
    required this.secondaryLabel,
    required this.onSecondary,
  });

  /// SVG asset drawn in white on the badge.
  final String icon;
  final String title;
  final String message;
  final String primaryLabel;
  final VoidCallback onPrimary;
  final String secondaryLabel;
  final VoidCallback onSecondary;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Align(
      alignment: const Alignment(0, -0.35),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            _Badge(icon: icon),
            Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 32,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: context.text.heading2.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    Text(
                      message,
                      textAlign: TextAlign.center,
                      style: context.text.labelDefault.copyWith(
                        color: colors.info,
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 20,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        isLoading: false,
                        height: 56,
                        title: primaryLabel,
                        onPressed: onPrimary,
                      ),
                    ),
                    CustomTextButton(
                      title: secondaryLabel,
                      style: context.text.labelDefault.copyWith(
                        color: colors.primary,
                      ),
                      onPressed: onSecondary,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Icon on a gradient circle inside two soft rings.
class _Badge extends StatelessWidget {
  const _Badge({required this.icon});

  final String icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 158,
            height: 158,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primaryActive.withValues(alpha: 0.1),
                width: 0.9,
              ),
            ),
          ),
          Container(
            width: 148,
            height: 148,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primaryActive.withValues(alpha: 0.2),
                width: 0.9,
              ),
            ),
          ),
          Container(
            width: 134,
            height: 134,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primaryActive.withValues(alpha: 0.3),
            ),
          ),
          Container(
            width: 84,
            height: 84,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: colors.dentaGradient,
            ),
            child: SvgPicture.asset(
              icon,
              width: 48,
              height: 48,
              colorFilter: const ColorFilter.mode(
                Colors.white,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
