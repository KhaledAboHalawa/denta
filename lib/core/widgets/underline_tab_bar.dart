import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Row of equal-width text tabs over a thin track, with an indicator under
/// the selected one.
class UnderlineTabBar extends StatelessWidget {
  const UnderlineTabBar({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  }) : assert(labels.length >= 2);

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final count = labels.length;

    return Column(
      children: [
        Row(
          children: [
            for (final (index, label) in labels.indexed)
              Expanded(
                child: _Tab(
                  title: label,
                  selected: index == selectedIndex,
                  onTap: () => onChanged(index),
                ),
              ),
          ],
        ),
        Stack(
          children: [
            Container(
              height: 2,
              decoration: BoxDecoration(
                color: colors.info.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(
                -1 + 2 * selectedIndex / (count - 1),
                0,
              ),
              child: FractionallySizedBox(
                widthFactor: 1 / count,
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: SizedBox(
        height: 36,
        width: double.infinity,
        child: Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: 24,
            child: Center(
              child: Text(
                title,
                style: context.text.bodyMedium.copyWith(
                  color: selected ? colors.primary : colors.info,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
