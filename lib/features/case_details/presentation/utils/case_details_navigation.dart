import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';

extension CaseDetailsNavigation on BuildContext {
  /// Details of one of the student's cases.
  void openCaseDetails(String caseId) =>
      pushNamed(RoutePaths.caseDetailsPath, pathParameters: {'id': caseId});
}
