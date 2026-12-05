import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/widgets/case_field_frame.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Read-only field that opens a picker when tapped, with a leading icon.
class CaseTapField extends StatelessWidget {
  const CaseTapField({
    super.key,
    required this.label,
    required this.hint,
    required this.leadingIcon,
    required this.onTap,
    this.value,
    this.errorText,
  });

  final String label;
  final String hint;
  final String leadingIcon;
  final String? value;
  final String? errorText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return CaseFieldFrame(
      label: label,
      errorText: errorText,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          height: 52,
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
          decoration: caseFieldDecoration(context, hasError: errorText != null),
          child: Row(
            children: [
              SvgPicture.asset(
                leadingIcon,
                width: 16,
                height: 16,
                colorFilter: ColorFilter.mode(colors.info, BlendMode.srcIn),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  value ?? hint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: value == null
                      ? context.text.captionDefault.copyWith(color: colors.info)
                      : context.text.bodyDefault,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
