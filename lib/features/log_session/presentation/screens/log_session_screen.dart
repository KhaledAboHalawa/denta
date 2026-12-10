import 'package:denta/core/di/dependency_injection.dart';
import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/widgets/custom_app_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../../domain/entities/log_session_outcome.dart';
import '../cubit/log_session_cubit.dart';
import '../utils/log_session_args.dart';
import '../utils/log_session_navigation.dart';
import '../widgets/log_session_actions.dart';
import '../widgets/log_session_form.dart';

class LogSessionScreen extends StatelessWidget {
  const LogSessionScreen({super.key, required this.args});

  final LogSessionArgs args;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) => getIt<LogSessionCubit>()
        ..doIntent(
          LogSessionStartedEvent(
            caseId: args.caseId,
            currentVisit: args.currentVisit,
            totalVisits: args.totalVisits,
          ),
        ),
      child: BlocListener<LogSessionCubit, LogSessionState>(
        listenWhen: (previous, current) =>
            previous.submitResponse != current.submitResponse,
        listener: (context, state) {
          final messenger = ScaffoldMessenger.of(context);
          final response = state.submitResponse;
          if (response.isSuccess) {
            switch (response.data!) {
              case LogSessionOutcome.sessionSaved:
                messenger.showSnackBar(
                  SnackBar(content: Text(l10n.logSessionSaved)),
                );
                context.pop(true);
              case LogSessionOutcome.caseCompleted:
                context.openCaseCompleted();
              case LogSessionOutcome.referralRequested:
                context.openReferralRequested();
            }
          } else if (response.isError) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.logSessionFailed)),
            );
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(title: l10n.logSession),
          body: const SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: EdgeInsets.fromLTRB(20, 8, 20, 24),
                    child: LogSessionForm(),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: LogSessionActions(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
