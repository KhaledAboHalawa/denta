import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.isLoading,
    this.onPressed,
    required this.title,
    this.shrink = false,
    this.backgroundColor,
    this.foregroundColor,
    this.borderColor,
    this.height,
  });
  final Color? backgroundColor;
  final Color? foregroundColor;

  /// Border colour. Defaults to the background colour.
  final Color? borderColor;
  final bool isLoading;
  final bool shrink;

  /// Optional fixed height (design uses 56). Null keeps the theme-driven size.
  final double? height;
  final String title;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: SizedBox(
        width: shrink ? null : double.infinity,
        height: height,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            side: BorderSide(
              color: onPressed == null
                  ? Colors.transparent
                  : borderColor ?? backgroundColor ?? context.appColors.primary,
            ),
          ),
          onPressed: isLoading ? () {} : onPressed,
          child: isLoading
              ? const CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                  constraints: BoxConstraints(minWidth: 23, minHeight: 23),
                )
              // Shrinks a label that is wider than the button instead of
              // clipping it.
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    title,
                    maxLines: 1,
                    style: context.text.buttonDefault.copyWith(
                      color: foregroundColor,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
