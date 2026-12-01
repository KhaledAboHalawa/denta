import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Keyword chip with a remove button.
class KeywordChip extends StatelessWidget {
  const KeywordChip({super.key, required this.label, required this.onRemove});

  final String label;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 9),
      decoration: BoxDecoration(
        color: colors.secondaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          Text(
            label,
            style: context.text.labelDefault.copyWith(color: colors.primary),
          ),
          RemoveDot(color: colors.secondary, onTap: onRemove),
        ],
      ),
    );
  }
}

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
                RemoveDot(color: colors.secondaryLight, onTap: onRemove),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class RemoveDot extends StatelessWidget {
  const RemoveDot({super.key, required this.color, required this.onTap});

  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 20,
        height: 20,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: SvgPicture.asset(
          AppIcons.close,
          width: 12,
          height: 12,
          colorFilter: ColorFilter.mode(
            context.appColors.primary,
            BlendMode.srcIn,
          ),
        ),
      ),
    );
  }
}
