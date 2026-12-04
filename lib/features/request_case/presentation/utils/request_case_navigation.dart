import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';

extension RequestCaseNavigation on BuildContext {
  /// The "Request New Case" form.
  void openRequestCase() => pushNamed(RoutePaths.requestCasePath);

  /// Confirmation after the request was sent. Replaces the form, so back does
  /// not return to a form that was already submitted.
  void openRequestSubmitted() =>
      pushReplacementNamed(RoutePaths.requestSubmittedPath);
}
