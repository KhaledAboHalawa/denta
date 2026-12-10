import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/routing/route_paths.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/core/widgets/status_result_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Shown after the last session was saved and the patient was asked to
/// consent to a referral.
class ReferralRequestedScreen extends StatelessWidget {
  const ReferralRequestedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Back leads Home, which reloads the cases, not to a stale screen.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go(RoutePaths.mainPath);
      },
      child: Scaffold(
        body: SafeArea(
          child: StatusResultView(
            icon: AppIcons.hourglass,
            title: l10n.referralConsentTitle,
            message: l10n.referralConsentMessage,
            primaryLabel: l10n.ratePatient,
            // TODO: open the rate patient flow once it exists.
            onPrimary: () {},
            secondaryLabel: l10n.backToHome,
            onSecondary: () => context.go(RoutePaths.mainPath),
          ),
        ),
      ),
    );
  }
}
