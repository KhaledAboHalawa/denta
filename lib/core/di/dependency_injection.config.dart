// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/active_cases/data/datasources/active_cases_data_source.dart'
    as _i663;
import '../../features/active_cases/data/repositories/active_cases_repo_impl.dart'
    as _i364;
import '../../features/active_cases/domain/repositories/active_cases_repo.dart'
    as _i277;
import '../../features/active_cases/domain/usecases/get_active_cases_use_case.dart'
    as _i724;
import '../../features/active_cases/presentation/cubit/active_cases_cubit.dart'
    as _i987;
import '../../features/case_details/data/datasources/case_details_data_source.dart'
    as _i329;
import '../../features/case_details/data/repositories/case_details_repo_impl.dart'
    as _i1064;
import '../../features/case_details/domain/repositories/case_details_repo.dart'
    as _i256;
import '../../features/case_details/domain/usecases/get_case_details_use_case.dart'
    as _i169;
import '../../features/case_details/presentation/cubit/case_details_cubit.dart'
    as _i930;
import '../../features/chat/data/datasources/chat_local_data_source.dart'
    as _i94;
import '../../features/chat/data/datasources/chat_realtime_data_source.dart'
    as _i358;
import '../../features/chat/data/datasources/chat_remote_data_source.dart'
    as _i980;
import '../../features/chat/data/datasources/mock_chat_realtime_data_source.dart'
    as _i129;
import '../../features/chat/data/repositories/chat_repo_impl.dart' as _i250;
import '../../features/chat/domain/repositories/chat_repo.dart' as _i829;
import '../../features/chat/domain/usecases/flush_outbox_use_case.dart'
    as _i116;
import '../../features/chat/domain/usecases/get_cached_messages_use_case.dart'
    as _i1024;
import '../../features/chat/domain/usecases/mark_seen_use_case.dart' as _i36;
import '../../features/chat/domain/usecases/observe_chat_events_use_case.dart'
    as _i581;
import '../../features/chat/domain/usecases/refresh_messages_use_case.dart'
    as _i683;
import '../../features/chat/domain/usecases/send_attachment_use_case.dart'
    as _i968;
import '../../features/chat/domain/usecases/send_message_use_case.dart'
    as _i500;
import '../../features/chat/presentation/cubit/chat_cubit.dart' as _i305;
import '../../features/forgot_password/presentation/bloc/forgot_password_bloc.dart'
    as _i161;
import '../../features/log_session/data/datasources/log_session_data_source.dart'
    as _i292;
import '../../features/log_session/data/repositories/log_session_repo_impl.dart'
    as _i4;
import '../../features/log_session/domain/repositories/log_session_repo.dart'
    as _i274;
import '../../features/log_session/domain/usecases/log_session_rules_use_case.dart'
    as _i384;
import '../../features/log_session/domain/usecases/submit_log_session_use_case.dart'
    as _i972;
import '../../features/log_session/presentation/cubit/log_session_cubit.dart'
    as _i153;
import '../../features/notifications/data/datasources/notifications_local_data_source.dart'
    as _i1034;
import '../../features/notifications/data/repositories/notifications_repository_impl.dart'
    as _i201;
import '../../features/notifications/domain/repositories/notifications_repository.dart'
    as _i563;
import '../../features/notifications/domain/usecases/delete_notification_use_case.dart'
    as _i1005;
import '../../features/notifications/domain/usecases/get_notifications_use_case.dart'
    as _i373;
import '../../features/notifications/domain/usecases/mark_all_notifications_read_use_case.dart'
    as _i736;
import '../../features/notifications/domain/usecases/mark_notification_read_use_case.dart'
    as _i734;
import '../../features/notifications/presentation/bloc/notifications_bloc.dart'
    as _i1041;
import '../../features/onboarding/data/data_source/onboarding_data_source.dart'
    as _i304;
import '../../features/onboarding/data/repo/onboarding_repo_impl.dart' as _i527;
import '../../features/onboarding/domain/repo/onboarding_repo.dart' as _i211;
import '../../features/onboarding/domain/use_case/get_onboarding_status_use_case.dart'
    as _i386;
import '../../features/onboarding/domain/use_case/save_onboarding_completion_use_case.dart'
    as _i551;
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart'
    as _i807;
import '../../features/pending_matches/data/datasources/pending_matches_data_source.dart'
    as _i294;
import '../../features/pending_matches/data/repositories/pending_matches_repo_impl.dart'
    as _i33;
import '../../features/pending_matches/domain/repositories/pending_matches_repo.dart'
    as _i489;
import '../../features/pending_matches/domain/usecases/get_pending_matches_use_case.dart'
    as _i894;
import '../../features/pending_matches/presentation/cubit/pending_matches_cubit.dart'
    as _i193;
import '../../features/questionnaire/data/datasources/questionnaire_data_source.dart'
    as _i945;
import '../../features/questionnaire/data/repositories/questionnaire_repo_impl.dart'
    as _i521;
import '../../features/questionnaire/domain/repositories/questionnaire_repo.dart'
    as _i1006;
import '../../features/questionnaire/domain/usecases/get_universities_use_case.dart'
    as _i920;
import '../../features/questionnaire/domain/usecases/save_profile_extras_use_case.dart'
    as _i501;
import '../../features/questionnaire/domain/usecases/submit_verification_info_use_case.dart'
    as _i672;
import '../../features/questionnaire/presentation/cubit/questionnaire_cubit.dart'
    as _i876;
import '../../features/register/data/datasources/register_data_source.dart'
    as _i477;
import '../../features/register/data/repositories/register_repo_impl.dart'
    as _i200;
import '../../features/register/domain/repository/register_repo.dart' as _i837;
import '../../features/register/domain/usecases/register_use_case.dart'
    as _i441;
import '../../features/register/presentation/bloc/register_bloc.dart' as _i771;
import '../../features/request_case/data/datasources/request_case_data_source.dart'
    as _i243;
import '../../features/request_case/data/repositories/request_case_repo_impl.dart'
    as _i222;
import '../../features/request_case/domain/repositories/request_case_repo.dart'
    as _i772;
import '../../features/request_case/domain/usecases/case_request_lists_use_case.dart'
    as _i916;
import '../../features/request_case/domain/usecases/get_case_types_use_case.dart'
    as _i444;
import '../../features/request_case/domain/usecases/submit_case_request_use_case.dart'
    as _i327;
import '../../features/request_case/domain/usecases/validate_case_request_use_case.dart'
    as _i561;
import '../../features/request_case/presentation/cubit/request_case_cubit.dart'
    as _i923;
import '../../features/sign_in/presentation/bloc/sign_in_bloc.dart' as _i640;
import '../localization/locale_cubit.dart' as _i960;
import '../network/localizaton_interceptor.dart' as _i356;
import '../shared/cases/calculate_case_progress_use_case.dart' as _i443;
import '../shared/theming/cubit/theming_cubit.dart' as _i137;
import 'modules.dart' as _i738;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio());
    gh.lazySingleton<_i443.CalculateCaseProgressUseCase>(
      () => _i443.CalculateCaseProgressUseCase(),
    );
    gh.lazySingleton<_i663.ActiveCasesDataSource>(
      () => _i663.ActiveCasesDataSource(),
    );
    gh.lazySingleton<_i329.CaseDetailsDataSource>(
      () => _i329.CaseDetailsDataSource(),
    );
    gh.lazySingleton<_i94.ChatLocalDataSource>(
      () => _i94.ChatLocalDataSource(),
    );
    gh.lazySingleton<_i980.ChatRemoteDataSource>(
      () => _i980.ChatRemoteDataSource(),
    );
    gh.lazySingleton<_i161.ForgotPasswordCubit>(
      () => _i161.ForgotPasswordCubit(),
    );
    gh.lazySingleton<_i292.LogSessionDataSource>(
      () => _i292.LogSessionDataSource(),
    );
    gh.lazySingleton<_i384.LogSessionRulesUseCase>(
      () => _i384.LogSessionRulesUseCase(),
    );
    gh.lazySingleton<_i1034.NotificationsLocalDataSource>(
      () => _i1034.NotificationsLocalDataSource(),
    );
    gh.lazySingleton<_i294.PendingMatchesDataSource>(
      () => _i294.PendingMatchesDataSource(),
    );
    gh.lazySingleton<_i243.RequestCaseDataSource>(
      () => _i243.RequestCaseDataSource(),
    );
    gh.lazySingleton<_i916.CaseRequestListsUseCase>(
      () => _i916.CaseRequestListsUseCase(),
    );
    gh.lazySingleton<_i561.ValidateCaseRequestUseCase>(
      () => _i561.ValidateCaseRequestUseCase(),
    );
    gh.lazySingleton<_i640.SignInCubit>(() => _i640.SignInCubit());
    gh.lazySingleton<_i358.ChatRealtimeDataSource>(
      () => _i129.MockChatRealtimeDataSource(),
    );
    gh.factory<String>(() => registerModule.baseUrl, instanceName: 'BaseUrl');
    gh.lazySingleton<_i563.NotificationsRepository>(
      () => _i201.NotificationsRepositoryImpl(
        localDataSource: gh<_i1034.NotificationsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i489.PendingMatchesRepo>(
      () => _i33.PendingMatchesRepoImpl(
        pendingMatchesDataSource: gh<_i294.PendingMatchesDataSource>(),
      ),
    );
    gh.lazySingleton<_i256.CaseDetailsRepo>(
      () => _i1064.CaseDetailsRepoImpl(
        caseDetailsDataSource: gh<_i329.CaseDetailsDataSource>(),
      ),
    );
    gh.lazySingleton<_i829.ChatRepo>(
      () => _i250.ChatRepoImpl(
        chatLocalDataSource: gh<_i94.ChatLocalDataSource>(),
        chatRemoteDataSource: gh<_i980.ChatRemoteDataSource>(),
        chatRealtimeDataSource: gh<_i358.ChatRealtimeDataSource>(),
      ),
    );
    gh.lazySingleton<_i945.QuestionnaireDataSource>(
      () => _i945.QuestionnaireDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i477.RegisterDataSource>(
      () => _i477.RegisterDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1006.QuestionnaireRepo>(
      () => _i521.QuestionnaireRepoImpl(
        questionnaireDataSource: gh<_i945.QuestionnaireDataSource>(),
      ),
    );
    gh.lazySingleton<_i1005.DeleteNotificationUseCase>(
      () => _i1005.DeleteNotificationUseCase(
        repository: gh<_i563.NotificationsRepository>(),
      ),
    );
    gh.lazySingleton<_i373.GetNotificationsUseCase>(
      () => _i373.GetNotificationsUseCase(
        repository: gh<_i563.NotificationsRepository>(),
      ),
    );
    gh.lazySingleton<_i736.MarkAllNotificationsReadUseCase>(
      () => _i736.MarkAllNotificationsReadUseCase(
        repository: gh<_i563.NotificationsRepository>(),
      ),
    );
    gh.lazySingleton<_i734.MarkNotificationReadUseCase>(
      () => _i734.MarkNotificationReadUseCase(
        repository: gh<_i563.NotificationsRepository>(),
      ),
    );
    gh.lazySingleton<_i837.RegisterRepo>(
      () => _i200.RegisterRepoImpl(
        registerDataSource: gh<_i477.RegisterDataSource>(),
      ),
    );
    gh.lazySingleton<_i274.LogSessionRepo>(
      () => _i4.LogSessionRepoImpl(
        logSessionDataSource: gh<_i292.LogSessionDataSource>(),
      ),
    );
    gh.lazySingleton<_i960.LocaleCubit>(
      () => _i960.LocaleCubit(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i137.ThemeCubit>(
      () => _i137.ThemeCubit(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i304.OnboardingDataSource>(
      () => _i304.OnboardingDataSource(
        sharedPreferences: gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i772.RequestCaseRepo>(
      () => _i222.RequestCaseRepoImpl(
        requestCaseDataSource: gh<_i243.RequestCaseDataSource>(),
      ),
    );
    gh.lazySingleton<_i116.FlushOutboxUseCase>(
      () => _i116.FlushOutboxUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i1024.GetCachedMessagesUseCase>(
      () => _i1024.GetCachedMessagesUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i36.MarkSeenUseCase>(
      () => _i36.MarkSeenUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i581.ObserveChatEventsUseCase>(
      () => _i581.ObserveChatEventsUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i683.RefreshMessagesUseCase>(
      () => _i683.RefreshMessagesUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i968.SendAttachmentUseCase>(
      () => _i968.SendAttachmentUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i500.SendMessageUseCase>(
      () => _i500.SendMessageUseCase(chatRepo: gh<_i829.ChatRepo>()),
    );
    gh.lazySingleton<_i277.ActiveCasesRepo>(
      () => _i364.ActiveCasesRepoImpl(
        activeCasesDataSource: gh<_i663.ActiveCasesDataSource>(),
      ),
    );
    gh.lazySingleton<_i1041.NotificationsCubit>(
      () => _i1041.NotificationsCubit(
        gh<_i373.GetNotificationsUseCase>(),
        gh<_i734.MarkNotificationReadUseCase>(),
        gh<_i736.MarkAllNotificationsReadUseCase>(),
        gh<_i1005.DeleteNotificationUseCase>(),
      ),
    );
    gh.lazySingleton<_i972.SubmitLogSessionUseCase>(
      () => _i972.SubmitLogSessionUseCase(
        logSessionRepo: gh<_i274.LogSessionRepo>(),
        logSessionRulesUseCase: gh<_i384.LogSessionRulesUseCase>(),
      ),
    );
    gh.factory<_i153.LogSessionCubit>(
      () => _i153.LogSessionCubit(
        gh<_i384.LogSessionRulesUseCase>(),
        gh<_i972.SubmitLogSessionUseCase>(),
      ),
    );
    gh.lazySingleton<_i920.GetUniversitiesUseCase>(
      () => _i920.GetUniversitiesUseCase(
        questionnaireRepo: gh<_i1006.QuestionnaireRepo>(),
      ),
    );
    gh.lazySingleton<_i501.SaveProfileExtrasUseCase>(
      () => _i501.SaveProfileExtrasUseCase(
        questionnaireRepo: gh<_i1006.QuestionnaireRepo>(),
      ),
    );
    gh.lazySingleton<_i672.SubmitVerificationInfoUseCase>(
      () => _i672.SubmitVerificationInfoUseCase(
        questionnaireRepo: gh<_i1006.QuestionnaireRepo>(),
      ),
    );
    gh.lazySingleton<_i894.GetPendingMatchesUseCase>(
      () => _i894.GetPendingMatchesUseCase(
        pendingMatchesRepo: gh<_i489.PendingMatchesRepo>(),
      ),
    );
    gh.lazySingleton<_i169.GetCaseDetailsUseCase>(
      () => _i169.GetCaseDetailsUseCase(
        caseDetailsRepo: gh<_i256.CaseDetailsRepo>(),
        calculateCaseProgressUseCase: gh<_i443.CalculateCaseProgressUseCase>(),
      ),
    );
    gh.factory<_i193.PendingMatchesCubit>(
      () => _i193.PendingMatchesCubit(gh<_i894.GetPendingMatchesUseCase>()),
    );
    gh.lazySingleton<_i441.RegisterUseCase>(
      () => _i441.RegisterUseCase(registerRepo: gh<_i837.RegisterRepo>()),
    );
    gh.factory<_i876.QuestionnaireCubit>(
      () => _i876.QuestionnaireCubit(
        gh<_i920.GetUniversitiesUseCase>(),
        gh<_i672.SubmitVerificationInfoUseCase>(),
        gh<_i501.SaveProfileExtrasUseCase>(),
      ),
    );
    gh.lazySingleton<_i771.RegisterBloc>(
      () => _i771.RegisterBloc(gh<_i441.RegisterUseCase>()),
    );
    gh.lazySingleton<_i356.LocalizatonInterceptor>(
      () => _i356.LocalizatonInterceptor(gh<_i960.LocaleCubit>()),
    );
    gh.factory<_i930.CaseDetailsCubit>(
      () => _i930.CaseDetailsCubit(gh<_i169.GetCaseDetailsUseCase>()),
    );
    gh.lazySingleton<_i444.GetCaseTypesUseCase>(
      () => _i444.GetCaseTypesUseCase(
        requestCaseRepo: gh<_i772.RequestCaseRepo>(),
      ),
    );
    gh.lazySingleton<_i327.SubmitCaseRequestUseCase>(
      () => _i327.SubmitCaseRequestUseCase(
        requestCaseRepo: gh<_i772.RequestCaseRepo>(),
      ),
    );
    gh.factory<_i305.ChatCubit>(
      () => _i305.ChatCubit(
        observeChatEventsUseCase: gh<_i581.ObserveChatEventsUseCase>(),
        getCachedMessagesUseCase: gh<_i1024.GetCachedMessagesUseCase>(),
        refreshMessagesUseCase: gh<_i683.RefreshMessagesUseCase>(),
        sendMessageUseCase: gh<_i500.SendMessageUseCase>(),
        flushOutboxUseCase: gh<_i116.FlushOutboxUseCase>(),
        sendAttachmentUseCase: gh<_i968.SendAttachmentUseCase>(),
        markSeenUseCase: gh<_i36.MarkSeenUseCase>(),
      ),
    );
    gh.lazySingleton<_i724.GetActiveCasesUseCase>(
      () => _i724.GetActiveCasesUseCase(
        activeCasesRepo: gh<_i277.ActiveCasesRepo>(),
        calculateCaseProgressUseCase: gh<_i443.CalculateCaseProgressUseCase>(),
      ),
    );
    gh.lazySingleton<_i386.GetOnboardingStatusUseCase>(
      () => _i386.GetOnboardingStatusUseCase(
        onboardingDataSource: gh<_i304.OnboardingDataSource>(),
      ),
    );
    gh.lazySingleton<_i551.SaveOnboardingCompletionUseCase>(
      () => _i551.SaveOnboardingCompletionUseCase(
        onboardingDataSource: gh<_i304.OnboardingDataSource>(),
      ),
    );
    gh.lazySingleton<_i807.OnboardingCubit>(
      () => _i807.OnboardingCubit(gh<_i551.SaveOnboardingCompletionUseCase>()),
    );
    gh.lazySingleton<_i211.OnboardingRepo>(
      () => _i527.OnboardingRepoImpl(
        onboardingDataSource: gh<_i304.OnboardingDataSource>(),
      ),
    );
    gh.factory<_i987.ActiveCasesCubit>(
      () => _i987.ActiveCasesCubit(gh<_i724.GetActiveCasesUseCase>()),
    );
    gh.factory<_i923.RequestCaseCubit>(
      () => _i923.RequestCaseCubit(
        gh<_i444.GetCaseTypesUseCase>(),
        gh<_i916.CaseRequestListsUseCase>(),
        gh<_i561.ValidateCaseRequestUseCase>(),
        gh<_i327.SubmitCaseRequestUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i738.RegisterModule {}
