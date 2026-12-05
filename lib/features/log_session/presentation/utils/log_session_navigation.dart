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
}
