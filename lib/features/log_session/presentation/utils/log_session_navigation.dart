import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import 'log_session_args.dart';

extension LogSessionNavigation on BuildContext {
  /// Opens the log session form. Resolves to `true` when a session was
  /// saved, so the caller can refresh what it shows.
  Future<bool?> openLogSession(LogSessionArgs args) => pushNamed<bool>(
    RoutePaths.logSessionPath,
    pathParameters: {'id': args.caseId},
    extra: args,
  );

  /// Confirmation after the last session completed the case. Replaces the
  /// form, so back does not return to a form that was already submitted.
  void openCaseCompleted() =>
      pushReplacementNamed(RoutePaths.caseCompletedPath);

  /// Confirmation after the patient was asked to consent to a referral.
  void openReferralRequested() =>
      pushReplacementNamed(RoutePaths.referralRequestedPath);
}
