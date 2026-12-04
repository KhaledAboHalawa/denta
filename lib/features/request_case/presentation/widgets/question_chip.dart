import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/widgets/circle_close_button.dart';
import 'package:material_ui/material_ui.dart';

/// A numbered patient question with a remove button.
class QuestionChip extends StatelessWidget {
  const QuestionChip({
    super.key,
    required this.number,
    required this.text,
    required this.onRemove,
  });

  final int number;
  final String text;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Row(
      spacing: 10,
      children: [
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.secondaryLight,
            shape: BoxShape.circle,
          ),
          child: Text(
            '$number',
            style: context.text.labelDefault.copyWith(color: colors.primary),
          ),
        ),
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
            decoration: BoxDecoration(
              color: colors.secondaryLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.primaryActive, width: 0.9),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Flexible(
                  child: Text(
                    text,
                    style: context.text.labelDefault.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ),
                CircleCloseButton(
                  color: colors.secondaryLight,
                  onTap: onRemove,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
