import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/widgets/custom_button.dart';
import 'package:denta/features/log_session/presentation/cubit/log_session_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/base_state/base_state.dart';

/// Buttons at the bottom of the log session screen. The last visit, without
/// an extra one, completes the case; every other save updates it.
///
/// Turning "extra visit" on or off animates between the two layouts: the
/// "Complete And Refer" button slides away and the other button takes its
/// place.
class LogSessionActions extends StatelessWidget {
  const LogSessionActions({super.key});

  static const double _buttonHeight = 56;
  static const double _gap = 12;
  static const Duration _duration = Duration(milliseconds: 300);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return BlocBuilder<LogSessionCubit, LogSessionState>(
      builder: (context, state) {
        final isLoading = state.submitResponse.isLoading;
        void submit({bool referCase = false}) {
          FocusManager.instance.primaryFocus?.unfocus();
          context.read<LogSessionCubit>().doIntent(
            LogSessionSubmitEvent(referCase: referCase),
          );
        }

        final completesCase =
            state.isFinalVisit && !state.params.extraVisitNeeded;

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(end: completesCase ? 1 : 0),
          duration: _duration,
          curve: Curves.easeInOut,
          builder: (context, progress, _) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final halfWidth = (constraints.maxWidth - _gap) / 2;

                return Row(
                  children: [
                    if (progress > 0) ...[
                      // The button keeps its full width and is clipped as
                      // the space around it shrinks, so its label does not
                      // reflow during the animation.
                      SizedBox(
                        width: halfWidth * progress,
                        height: _buttonHeight,
                        child: ClipRect(
                          child: OverflowBox(
                            alignment: AlignmentDirectional.centerStart,
                            minWidth: halfWidth,
                            maxWidth: halfWidth,
                            child: Opacity(
                              opacity: progress,
                              child: IgnorePointer(
                                ignoring: !completesCase,
                                child: CustomButton(
                                  isLoading:
                                      isLoading && state.submittingReferral,
                                  height: _buttonHeight,
                                  title: l10n.completeAndRefer,
                                  backgroundColor: colors.secondaryLight,
                                  foregroundColor: colors.primary,
                                  borderColor: colors.primaryAccent,
                                  onPressed: () => submit(referCase: true),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: _gap * progress),
                    ],
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: CustomButton(
                          key: ValueKey(completesCase),
                          isLoading: isLoading && !state.submittingReferral,
                          height: _buttonHeight,
                          title: completesCase
                              ? l10n.completeCase
                              : l10n.saveAndUpdate,
                          onPressed: submit,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}
