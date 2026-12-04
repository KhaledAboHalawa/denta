import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'case_field_frame.dart';

/// Text field of the request form: 52px high, or [height] for a multi-line
/// one, with an optional leading icon and a trailing widget (the "Add"
/// button).
class CaseTextField extends StatefulWidget {
  const CaseTextField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.leadingIcon,
    this.trailing,
    this.height,
    this.maxLength,
    this.counter,
    this.helperText,
    this.errorText,
    this.textInputAction,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final String? leadingIcon;
  final Widget? trailing;

  /// Makes the field multi-line with this fixed height.
  final double? height;
  final int? maxLength;
  final String? counter;
  final String? helperText;
  final String? errorText;
  final TextInputAction? textInputAction;

  @override
  State<CaseTextField> createState() => _CaseTextFieldState();
}

class _CaseTextFieldState extends State<CaseTextField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final multiLine = widget.height != null;

    return CaseFieldFrame(
      label: widget.label,
      counter: widget.counter,
      helperText: widget.helperText,
      errorText: widget.errorText,
      child: Container(
        height: widget.height ?? 52,
        padding: EdgeInsetsDirectional.only(
          start: 16,
          end: 16,
          top: multiLine ? 18 : 0,
          bottom: multiLine ? 18 : 0,
        ),
        decoration: caseFieldDecoration(
          context,
          focused: _focusNode.hasFocus,
          hasError: widget.errorText != null,
        ),
        child: Row(
          crossAxisAlignment: multiLine
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            if (widget.leadingIcon != null) ...[
              SvgPicture.asset(
                widget.leadingIcon!,
                width: 16,
                height: 16,
                colorFilter: ColorFilter.mode(colors.info, BlendMode.srcIn),
              ),
              const SizedBox(width: 8),
            ],
            Expanded(
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                textInputAction: widget.textInputAction,
                maxLines: multiLine ? null : 1,
                expands: multiLine,
                textAlignVertical: multiLine
                    ? TextAlignVertical.top
                    : TextAlignVertical.center,
                inputFormatters: [
                  if (widget.maxLength != null)
                    LengthLimitingTextInputFormatter(widget.maxLength),
                ],
                style: context.text.bodyDefault,
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: widget.hint,
                  hintStyle: context.text.captionDefault.copyWith(
                    color: colors.info,
                  ),
                ),
              ),
            ),
            if (widget.trailing != null) ...[
              const SizedBox(width: 8),
              widget.trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
