import 'package:denta/features/forgot_password/presentation/screens/forget_password_screen.dart';
import 'package:denta/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:denta/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';

import '../../features/main_layout/presentation/screens/main_screen.dart';
import '../../features/pending_matches/presentation/screens/edit_match_screen.dart';
import '../../features/pending_matches/presentation/screens/match_details_screen.dart';
import '../../features/pending_matches/presentation/screens/pending_matches_screen.dart';
import '../../features/request_case/presentation/screens/request_case_screen.dart';
import '../../features/request_case/presentation/screens/request_submitted_screen.dart';
import '../../features/onboarding/domain/use_case/get_onboarding_status_use_case.dart';
import '../../features/case_details/presentation/screens/case_details_screen.dart';
import '../../features/chat/presentation/screens/chat_screen.dart';
import '../../features/chat/presentation/utils/chat_args.dart';
import '../../features/log_session/presentation/screens/case_completed_screen.dart';
import '../../features/log_session/presentation/screens/log_session_screen.dart';
import '../../features/log_session/presentation/screens/referral_requested_screen.dart';
import '../../features/log_session/presentation/utils/log_session_args.dart';
import '../../features/questionnaire/presentation/screens/questionnaire_screen.dart';
import '../../features/register/presentation/screens/register_screen.dart';
import '../../features/sign_in/presentation/screens/sign_in_screen.dart';
import '../../features/user_role_selection/presentation/screens/role_selection_screen.dart';
import '../../features/user_role_selection/presentation/widgets/role_selection_section.dart';
import '../di/dependency_injection.dart';
import 'route_paths.dart';

final GoRouter router = GoRouter(
  initialLocation: RoutePaths.roleSelectionPath,
  routes: <RouteBase>[
    GoRoute(
      path: RoutePaths.onboardingPath,
      name: RoutePaths.onboardingPath,
      redirect: (context, state) {
        final onboardingCompleted = getIt<GetOnboardingStatusUseCase>().call();
        return onboardingCompleted.when(
          success: (data) {
            return null;
            // if (data) {
            //   return RoutePaths.roleSelectionPath;
            // }
            // return null;
          },
          error: (error) {
            return null;
          },
        );
      },
      pageBuilder: (BuildContext context, GoRouterState state) =>
          CupertinoPage(key: state.pageKey, child: const OnboardingScreen()),
    ),

    GoRoute(
      path: RoutePaths.roleSelectionPath,
      name: RoutePaths.roleSelectionPath,
      pageBuilder: (BuildContext context, GoRouterState state) =>
          const CupertinoPage(child: RoleSelectionScreen()),
      routes: [
        GoRoute(
          path: RoutePaths.registerPath,
          name: RoutePaths.registerPath,
          pageBuilder: (BuildContext context, GoRouterState state) =>
              CupertinoPage(
                key: state.pageKey,
                child: RegisterScreen(role: state.extra as UserRole),
              ),
        ),
        GoRoute(
          path: RoutePaths.signInPath,
          name: RoutePaths.signInPath,
          pageBuilder: (BuildContext context, GoRouterState state) =>
              const CupertinoPage(child: SignInScreen()),
        ),
      ],
    ),
    GoRoute(
      path: RoutePaths.forgetPasswordPath,
      name: RoutePaths.forgetPasswordPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: const ForgetPasswordScreen(),
      ),
    ),
    GoRoute(
      path: RoutePaths.questionnairePath,
      name: RoutePaths.questionnairePath,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const QuestionnaireScreen()),
    ),
    GoRoute(
      path: RoutePaths.notificationsPath,
      name: RoutePaths.notificationsPath,
      pageBuilder: (context, state) =>
          const CupertinoPage(child: NotificationsScreen()),
    ),
    GoRoute(
      path: RoutePaths.mainPath,
      name: RoutePaths.mainPath,
      pageBuilder: (context, state) => const CupertinoPage(child: MainScreen()),
    ),
    GoRoute(
      path: RoutePaths.pendingMatchesPath,
      name: RoutePaths.pendingMatchesPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: const PendingMatchesScreen(),
      ),
    ),
    GoRoute(
      path: '${RoutePaths.matchDetailsPath}/:id',
      name: RoutePaths.matchDetailsPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: MatchDetailsScreen(matchId: state.pathParameters['id']!),
      ),
    ),
    GoRoute(
      path: '${RoutePaths.editMatchPath}/:id',
      name: RoutePaths.editMatchPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: EditMatchScreen(matchId: state.pathParameters['id']!),
      ),
    ),
    GoRoute(
      path: RoutePaths.requestCasePath,
      name: RoutePaths.requestCasePath,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const RequestCaseScreen()),
    ),
    GoRoute(
      path: RoutePaths.requestSubmittedPath,
      name: RoutePaths.requestSubmittedPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: const RequestSubmittedScreen(),
      ),
    ),
    GoRoute(
      path: '${RoutePaths.caseDetailsPath}/:id',
      name: RoutePaths.caseDetailsPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: CaseDetailsScreen(caseId: state.pathParameters['id']!),
      ),
    ),
    GoRoute(
      path: '${RoutePaths.logSessionPath}/:id',
      name: RoutePaths.logSessionPath,
      // The form needs the visit numbers that came in `extra`.
      redirect: (context, state) =>
          state.extra is LogSessionArgs ? null : RoutePaths.mainPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: LogSessionScreen(args: state.extra as LogSessionArgs),
      ),
    ),
    GoRoute(
      path: '${RoutePaths.chatPath}/:id',
      name: RoutePaths.chatPath,
      // The chat needs the patient's name that came in `extra`.
      redirect: (context, state) =>
          state.extra is ChatArgs ? null : RoutePaths.mainPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: ChatScreen(args: state.extra as ChatArgs),
      ),
    ),
    GoRoute(
      path: RoutePaths.caseCompletedPath,
      name: RoutePaths.caseCompletedPath,
      pageBuilder: (context, state) =>
          CupertinoPage(key: state.pageKey, child: const CaseCompletedScreen()),
    ),
    GoRoute(
      path: RoutePaths.referralRequestedPath,
      name: RoutePaths.referralRequestedPath,
      pageBuilder: (context, state) => CupertinoPage(
        key: state.pageKey,
        child: const ReferralRequestedScreen(),
      ),
    ),
  ],
);
