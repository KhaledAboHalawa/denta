import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/routing/route_paths.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/core/widgets/custom_button.dart';
import 'package:denta/core/widgets/custom_text_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RequestSubmittedScreen extends StatelessWidget {
  const RequestSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: const Alignment(0, -0.35),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                const _CheckBadge(),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 32,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 8,
                      children: [
                        Text(
                          l10n.requestSubmittedTitle,
                          textAlign: TextAlign.center,
                          style: context.text.heading2.copyWith(
                            color: colors.primary,
                          ),
                        ),
                        Text(
                          l10n.requestSubmittedMessage,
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
                            title: l10n.requestSubmittedBackToHome,
                            onPressed: () => context.go(RoutePaths.mainPath),
                          ),
                        ),
                        CustomTextButton(
                          title: l10n.requestSubmittedViewPending,
                          style: context.text.labelDefault.copyWith(
                            color: colors.primary,
                          ),
                          // Home first, so back from pending matches returns
                          // to it.
                          onPressed: () {
                            context.go(RoutePaths.mainPath);
                            context.push(RoutePaths.pendingMatchesPath);
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Gradient check mark inside two soft rings.
class _CheckBadge extends StatelessWidget {
  const _CheckBadge();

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
              AppIcons.check,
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
