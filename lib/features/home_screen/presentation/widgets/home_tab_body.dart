import 'package:denta/core/di/dependency_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../active_cases/presentation/cubit/active_cases_cubit.dart';
import '../../../active_cases/presentation/widgets/active_cases_retry.dart';
import '../../../main_layout/presentation/widgets/request_case_floating_button.dart';
import '../../../pending_matches/presentation/widgets/pending_matches_section.dart';
import '../../../questionnaire/domain/entities/verification_info_params.dart';
import '../../../request_case/presentation/utils/request_case_navigation.dart';
import '../../../user_role_selection/presentation/widgets/role_selection_section.dart';
import '../../../active_cases/presentation/widgets/active_cases_widget.dart';
import 'home_header.dart';

class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ActiveCasesCubit>()..doIntent(const ActiveCasesLoadEvent()),
      child: const _HomeTabContent(),
    );
  }
}

class _HomeTabContent extends StatefulWidget {
  const _HomeTabContent();

  @override
  State<_HomeTabContent> createState() => _HomeTabContentState();
}

class _HomeTabContentState extends State<_HomeTabContent> {
  late final ScrollController _scrollController;
  final ValueNotifier<bool> _isExpanded = ValueNotifier<bool>(false);

  static const double _topZone = 24; // قرب الأعلى: دايماً expanded
  static const double _threshold = 24; // مسافة تغيير الاتجاه

  double _lastOffset = 0;
  double _accumulated = 0; // مجموع الحركة في الاتجاه الحالي

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  void _onScroll() {
    final pos = _scrollController.position;
    final offset = pos.pixels;

    // تجاهل الـ overscroll (bounce على iOS)
    if (offset < 0 || offset > pos.maxScrollExtent) {
      _lastOffset = offset;
      return;
    }

    // وصلت لأول الصفحة: ارجع للحالة الأولى
    if (offset <= _topZone) {
      _accumulated = 0;
      _lastOffset = offset;
      _isExpanded.value = false;
      return;
    }

    final delta = offset - _lastOffset;
    _lastOffset = offset;

    // السكرول لفوق (في النص) يتجاهل تماماً
    if (delta <= 0) {
      _accumulated = 0;
      return;
    }

    // السكرول لتحت: اتجمع لحد ما يعدّي الـ threshold
    _accumulated += delta;
    if (_accumulated > _threshold) {
      _isExpanded.value = true;
      _accumulated = 0;
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _isExpanded.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;
    final colors = context.appColors;
    return Stack(
      children: [
        CustomScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  SizedBox(height: padding.top),
                  // TODO: replace with the signed-in user's data once it exists.
                  const Skeletonizer(
                    enabled: false,
                    enableSwitchAnimation: true,
                    child: HomeHeader(
                      name: 'Ali El-Alfy',
                      role: UserRole.dentist,
                      gender: Gender.male,
                    ),
                  ),
                  BlocBuilder<ActiveCasesCubit, ActiveCasesState>(
                    builder: (context, state) {
                      if (state.cases.isError) {
                        return ActiveCasesRetry(
                          onRetry: () => context
                              .read<ActiveCasesCubit>()
                              .doIntent(const ActiveCasesLoadEvent()),
                        );
                      }
                      return ActiveCasesWidget(
                        cases: state.cases.data ?? [],
                        onRequestCase: () => context.openRequestCase(),
                        isLoading: !state.cases.isSuccess,
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),

            SliverToBoxAdapter(
              child: BlocSelector<ActiveCasesCubit, ActiveCasesState, bool?>(
                selector: (state) => state.cases.isSuccess
                    ? state.cases.data!.isNotEmpty
                    : (state.cases.isError ? false : null),
                builder: (context, hasActiveCases) =>
                    PendingMatchesSection(hasActiveCases: hasActiveCases),
              ),
            ),
          ],
        ),
        BlocSelector<ActiveCasesCubit, ActiveCasesState, bool?>(
          selector: (state) => state.cases.isSuccess
              ? state.cases.data!.isNotEmpty
              : (state.cases.isError ? false : null),
          builder: (context, hasActiveCases) =>
              (hasActiveCases != null && hasActiveCases)
              ? PositionedDirectional(
                  bottom: MediaQuery.of(context).padding.bottom + 12,
                  end: 20,
                  child: RequestCaseFloatingButton(
                    onPressed: () => context.openRequestCase(),
                    isExpaneded: _isExpanded,
                    child: Icon(
                      Icons.add_rounded,
                      fontWeight: .w500,
                      color: colors.white,
                      size: 26,
                    ),
                  ),
                )
              : const SizedBox(),
        ),
        PositionedDirectional(
          top: 0,
          start: 0,
          end: 0,
          child: IgnorePointer(
            child: Container(
              height: 60,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  end: Alignment.topCenter,
                  begin: Alignment.bottomCenter,
                  colors: [
                    colors.background.withValues(alpha: 0),
                    colors.background.withValues(alpha: 2.55 * 7),
                    colors.background,
                  ],
                  stops: const [0, 0.5, 1],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
