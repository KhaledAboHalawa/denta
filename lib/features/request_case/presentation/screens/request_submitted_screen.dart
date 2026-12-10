import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/routing/route_paths.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/core/widgets/status_result_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RequestSubmittedScreen extends StatelessWidget {
  const RequestSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: StatusResultView(
          icon: AppIcons.check,
          title: l10n.requestSubmittedTitle,
          message: l10n.requestSubmittedMessage,
          primaryLabel: l10n.backToHome,
          onPrimary: () => context.go(RoutePaths.mainPath),
          secondaryLabel: l10n.requestSubmittedViewPending,
          // Home first, so back from pending matches returns to it.
          onSecondary: () {
            context.go(RoutePaths.mainPath);
            context.push(RoutePaths.pendingMatchesPath);
          },
        ),
      ),
    );
  }
}
