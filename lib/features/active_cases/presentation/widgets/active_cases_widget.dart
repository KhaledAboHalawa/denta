import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/features/active_cases/domain/entities/active_case_with_progress_entity.dart';
import 'package:denta/features/active_cases/presentation/widgets/active_case_card.dart';
import 'package:denta/features/active_cases/presentation/cubit/active_cases_cubit.dart';
import 'package:denta/features/case_details/presentation/utils/case_details_navigation.dart';
import 'package:denta/features/log_session/presentation/utils/log_session_args.dart';
import 'package:denta/features/log_session/presentation/utils/log_session_navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/widgets/app_indicator.dart';
import '../../../home_screen/presentation/widgets/empty_active_case_card.dart';

class ActiveCasesWidget extends StatefulWidget {
  const ActiveCasesWidget({
    super.key,
    required this.cases,
    required this.onRequestCase,
    required this.isLoading,
  });

  /// The student's active cases. Once loaded, an empty list shows
  /// [EmptyActiveCaseCard].
  final List<ActiveCaseWithProgressEntity> cases;
  final VoidCallback onRequestCase;
  final bool isLoading;

  @override
  State<ActiveCasesWidget> createState() => _ActiveCasesWidgetState();
}

class _ActiveCasesWidgetState extends State<ActiveCasesWidget> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (!widget.isLoading && widget.cases.isEmpty) {
      return EmptyActiveCaseCard(onRequestCase: widget.onRequestCase);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        SizedBox(
          height: 280,
          child: widget.isLoading
              ? Skeletonizer(
                  child: ActiveCaseCard.dummy(appointment: DateTime.now()),
                )
              : PageView.builder(
                  itemCount: widget.cases.length,
                  onPageChanged: (value) => setState(() {
                    _currentIndex = value;
                  }),
                  itemBuilder: (context, index) {
                    final item = widget.cases[index];
                    final activeCase = item.activeCase;
                    return ActiveCaseCard(
                      caseTitle: activeCase.title,
                      patientName: activeCase.patientName,
                      clinicName: activeCase.clinicName,
                      appointment: activeCase.appointment,
                      currentVisit: activeCase.currentVisit,
                      totalVisits: activeCase.totalVisits,
                      progress: item.progress,
                      onLogSession: () async {
                        final saved = await context.openLogSession(
                          LogSessionArgs(
                            caseId: activeCase.id,
                            currentVisit: activeCase.currentVisit,
                            totalVisits: activeCase.totalVisits,
                          ),
                        );
                        if (saved == true && context.mounted) {
                          context.read<ActiveCasesCubit>().doIntent(
                            const ActiveCasesLoadEvent(),
                          );
                        }
                      },
                      onTap: () => context.openCaseDetails(activeCase.id),
                    );
                  },
                ),
        ),
        widget.isLoading
            ? const SizedBox.shrink()
            : AppIndicator(
                currentIndex: _currentIndex
                    .clamp(0, widget.cases.length - 1)
                    .toInt(),
                count: widget.cases.length,
                selected: context.appColors.primary,
                unSelected: context.appColors.primaryActive,
              ),
      ],
    );
  }
}
