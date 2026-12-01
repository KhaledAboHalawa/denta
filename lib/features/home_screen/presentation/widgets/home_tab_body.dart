import 'package:denta/core/di/dependency_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../../../active_cases/presentation/cubit/active_cases_cubit.dart';
import '../../../active_cases/presentation/widgets/active_cases_retry.dart';
import '../../../pending_matches/presentation/widgets/pending_matches_section.dart';
import '../../../questionnaire/domain/entities/verification_info_params.dart';
import '../../../request_case/presentation/utils/request_case_navigation.dart';
import '../../../user_role_selection/presentation/widgets/role_selection_section.dart';
import '../../../active_cases/presentation/widgets/active_cases_widget.dart';
import 'home_header.dart';

class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ActiveCasesCubit>()..doIntent(const ActiveCasesLoadEvent()),
      child: const _HomeTabContent(),
    );
  }
}

class _HomeTabContent extends StatelessWidget {
  const _HomeTabContent();

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;

    return Padding(
      padding: EdgeInsets.only(top: padding.top + 24),
      child: Column(
        spacing: 12,
        children: [
          // TODO: replace with the signed-in user's data once it exists.
          const Skeletonizer(
            enabled: false,
            enableSwitchAnimation: true,
            child: HomeHeader(
              name: 'Ali El-Alfy',
              role: UserRole.dentist,
              gender: Gender.male,
            ),
          ),
          BlocBuilder<ActiveCasesCubit, ActiveCasesState>(
            builder: (context, state) {
              if (state.cases.isError) {
                return ActiveCasesRetry(
                  onRetry: () => context.read<ActiveCasesCubit>().doIntent(
                    const ActiveCasesLoadEvent(),
                  ),
                );
              }
              return ActiveCasesWidget(
                cases: state.cases.data ?? [],
                onRequestCase: () => context.openRequestCase(),
                isLoading: !state.cases.isSuccess,
              );
            },
          ),
          Expanded(
            // `null` while the active cases are still loading.
            child: BlocSelector<ActiveCasesCubit, ActiveCasesState, bool?>(
              selector: (state) => state.cases.isSuccess
                  ? state.cases.data!.isNotEmpty
                  : (state.cases.isError ? false : null),
              builder: (context, hasActiveCases) =>
                  PendingMatchesSection(hasActiveCases: hasActiveCases),
            ),
          ),
        ],
      ),
    );
  }
}
