import 'package:denta/core/di/dependency_injection.dart';
import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/widgets/custom_app_bar.dart';
import 'package:denta/features/chat/presentation/utils/chat_args.dart';
import 'package:denta/features/chat/presentation/utils/chat_navigation.dart';
import 'package:denta/features/log_session/presentation/utils/log_session_args.dart';
import 'package:denta/features/log_session/presentation/utils/log_session_navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../cubit/case_details_cubit.dart';
import '../utils/case_details_placeholder.dart';
import '../widgets/case_details_content.dart';
import '../widgets/case_details_retry.dart';

class CaseDetailsScreen extends StatelessWidget {
  const CaseDetailsScreen({super.key, required this.caseId});

  final String caseId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) =>
          getIt<CaseDetailsCubit>()..doIntent(CaseDetailsLoadEvent(caseId)),
      child: Scaffold(
        appBar: CustomAppBar(title: l10n.caseDetailsTitle),
        body: SafeArea(
          child: BlocBuilder<CaseDetailsCubit, CaseDetailsState>(
            builder: (context, state) {
              if (state.details.isError) {
                return CaseDetailsRetry(
                  onRetry: () => context.read<CaseDetailsCubit>().doIntent(
                    CaseDetailsLoadEvent(caseId),
                  ),
                );
              }
              return Skeletonizer(
                enabled: !state.details.isSuccess,
                enableSwitchAnimation: true,
                child: CaseDetailsContent(
                  data: state.details.data ?? caseDetailsPlaceholder,
                  selectedTab: state.selectedTab,
                  onTabChanged: (tab) => context
                      .read<CaseDetailsCubit>()
                      .doIntent(CaseDetailsSelectTabEvent(tab)),
                  onOpenChat: () {
                    final details = state.details.data?.details;
                    if (details == null) return;
                    context.openChat(
                      ChatArgs(
                        caseId: details.id,
                        patientName: details.patientName,
                      ),
                    );
                  },
                  onLogSession: () async {
                    final details = state.details.data?.details;
                    if (details == null) return;
                    final saved = await context.openLogSession(
                      LogSessionArgs(
                        caseId: details.id,
                        currentVisit: details.currentVisit,
                        totalVisits: details.totalVisits,
                      ),
                    );
                    if (saved == true && context.mounted) {
                      context.read<CaseDetailsCubit>().doIntent(
                        CaseDetailsLoadEvent(caseId),
                      );
                    }
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
