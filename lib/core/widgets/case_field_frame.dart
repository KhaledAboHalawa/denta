import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Border of the request form's fields: the default one, the focused one
/// and the error one.
BoxDecoration caseFieldDecoration(
  BuildContext context, {
  bool focused = false,
  bool hasError = false,
}) {
  final colors = context.appColors;
  return BoxDecoration(
    color: colors.background,
    borderRadius: BorderRadius.circular(8),
    border: Border.all(
      color: hasError
          ? colors.error
          : (focused ? colors.primary : colors.info.withValues(alpha: 0.7)),
    ),
  );
}

/// Label (with an optional counter on the other side), the field itself and
/// the error or helper text under it.
class CaseFieldFrame extends StatelessWidget {
  const CaseFieldFrame({
    super.key,
    required this.label,
    required this.child,
    this.counter,
    this.helperText,
    this.errorText,
  });

  final String label;
  final Widget child;
  final String? counter;
  final String? helperText;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: context.text.bodyMedium)),
            if (counter != null)
              Text(
                counter!,
                style: context.text.captionDefault.copyWith(color: colors.info),
              ),
          ],
        ),
        const SizedBox(height: 6),
        child,
        if (errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            errorText!,
            style: context.text.captionDefault.copyWith(color: colors.error),
          ),
        ] else if (helperText != null) ...[
          const SizedBox(height: 12),
          Text(
            helperText!,
            style: context.text.captionDefault.copyWith(color: colors.infoDark),
          ),
        ],
      ],
    );
  }
}
