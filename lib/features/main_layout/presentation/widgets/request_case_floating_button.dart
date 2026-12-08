import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class RequestCaseFloatingButton extends StatefulWidget {
  const RequestCaseFloatingButton({
    super.key,
    this.onPressed,
    required this.isExpaneded,
    required this.child,
  });

  final VoidCallback? onPressed;
  final ValueListenable<bool> isExpaneded;
  final Widget child;

  @override
  State<RequestCaseFloatingButton> createState() =>
      _RequestCaseFloatingButtonState();
}

class _RequestCaseFloatingButtonState extends State<RequestCaseFloatingButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed,
      child: ValueListenableBuilder<bool>(
        valueListenable: widget.isExpaneded,
        builder: (context, isExpanded, child) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOutCubic,
            height: 56,
            width: isExpanded ? MediaQuery.sizeOf(context).width - 40 : 56,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(isExpanded ? 12 : 28),
              color: context.appColors.primary,
              boxShadow: [
                BoxShadow(
                  color: context.appColors.primary.withAlpha(
                    (2.55 * 35).toInt(),
                  ),
                  blurRadius: 7,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeIn,
              switchOutCurve: Curves.easeOut,
              child: isExpanded
                  ? Text(
                      AppLocalizations.of(context)!.requestNewCase,
                      key: const ValueKey('text'),
                      style: TextStyle(
                        color: context.appColors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : Icon(
                      Icons.add,
                      key: const ValueKey('icon'),
                      color: context.appColors.white,
                    ),
            ),
          );
        },
      ),
    );
  }
}
