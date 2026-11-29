import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../pending_matches/presentation/widgets/pending_matches_section.dart';
import '../../../questionnaire/domain/entities/verification_info_params.dart';
import '../../../user_role_selection/presentation/widgets/role_selection_section.dart';
import 'active_cases_widget.dart';
import 'home_header.dart';

class HomeTabBody extends StatelessWidget {
  const HomeTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    final padding = MediaQuery.of(context).padding;

    return Padding(
      padding: EdgeInsets.only(top: padding.top + 24),
      child: Column(
        spacing: 12,
        children: [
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
          ActiveCasesWidget(
            casesCount: 4,
            onRequestCase: () {},
            isLoading: false,
          ),
          const Expanded(child: PendingMatchesSection()),
        ],
      ),
    );
  }
}
