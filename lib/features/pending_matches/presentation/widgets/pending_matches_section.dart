import 'package:denta/core/di/dependency_injection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/pending_match_entity.dart';
import '../cubit/pending_matches_cubit.dart';
import '../utils/pending_match_navigation.dart';
import '../utils/pending_match_placeholders.dart';
import 'how_it_works_section.dart';
import 'pending_match_card.dart';
import 'pending_matches_retry.dart';

/// Home section: a short preview of the pending matches, a "View All" link
/// to the full list, and the "Request New Case" button.
class PendingMatchesSection extends StatelessWidget {
  const PendingMatchesSection({super.key, required this.hasActiveCases});

  /// Whether the user already has active cases, or `null` while that is still
  /// loading. The "Request New Case" button is offered here only when it is
  /// `true`; with no active cases the empty active-case card above already
  /// has one.
  final bool? hasActiveCases;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<PendingMatchesCubit>()
            ..doIntent(const PendingMatchesLoadEvent()),
      child: _SectionBody(hasActiveCases: hasActiveCases),
    );
  }
}

class _SectionBody extends StatelessWidget {
  const _SectionBody({required this.hasActiveCases});

  final bool? hasActiveCases;

  static const _previewCount = 3;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PendingMatchesCubit, PendingMatchesState>(
      builder: (context, state) {
        if (state.matches.isError) {
          return PendingMatchesRetry(
            onRetry: () => context.read<PendingMatchesCubit>().doIntent(
              const PendingMatchesLoadEvent(),
            ),
          );
        } else if (state.matches.isSuccess &&
            state.matches.data!.isEmpty &&
            hasActiveCases == false) {
          // First-timer: no active cases and no pending matches.
          return const SingleChildScrollView(child: HowItWorksSection());
        }
        // Skeleton until both the matches and the active cases are known.
        final isLoading = state.matches.isLoading || hasActiveCases == null;
        return Skeletonizer(
          enabled: isLoading,
          enableSwitchAnimation: true,
          child: _Preview(
            matches: isLoading
                ? pendingMatchPlaceholders
                : state.matches.data ?? [],
            previewCount: _previewCount,
            showRequestNewCase:
                state.matches.isSuccess && hasActiveCases == true,
          ),
        );
      },
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({
    required this.matches,
    required this.previewCount,
    required this.showRequestNewCase,
  });

  final List<PendingMatchEntity> matches;
  final int previewCount;
  final bool showRequestNewCase;

  static const double _buttonBottomGap = 8;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final preview = matches.take(previewCount).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                spacing: 8,
                children: [
                  Skeleton.keep(
                    child: Text(
                      l10n.pendingMatchesTitle,
                      style: context.text.heading3,
                    ),
                  ),
                  Skeleton.shade(
                    child: Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.secondaryLight,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        NumberFormat.decimalPattern(locale)
                            .format(matches.length),
                        style: context.text.bodyMedium.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Skeleton.keep(
                child: InkWell(
                  onTap: () => context.push(RoutePaths.pendingMatchesPath),
                  child: Text(
                    l10n.viewAll,
                    style: context.text.captionDefault.copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: colors.info,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (preview.isEmpty)
            Center(
              child: Text(
                l10n.pendingMatchesEmpty,
                style: context.text.bodyDefault,
              ),
            )
          else
            ...preview.map(
              (e) => PendingMatchCard(
                match: e,
                onViewDetails: () => context.openMatchDetails(e.id),
                onEdit: () => context.editMatch(e.id),
              ),
            ),
          SizedBox(
            height:
                56 + MediaQuery.of(context).padding.bottom + _buttonBottomGap,
          ),
        ],
      ),
    );
  }
}
