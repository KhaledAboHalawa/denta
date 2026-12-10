import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import 'chat_args.dart';

extension ChatNavigation on BuildContext {
  /// Opens the chat with the patient of a case.
  Future<void> openChat(ChatArgs args) => pushNamed(
    RoutePaths.chatPath,
    pathParameters: {'id': args.caseId},
    extra: args,
  );
}
