import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Small round "x" used on chips and thumbnails.
class CircleCloseButton extends StatelessWidget {
  const CircleCloseButton({super.key, required this.onTap, this.color});

  final VoidCallback onTap;

  /// Background of the circle. Defaults to the secondary colour.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          color: color ?? colors.secondary,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: SvgPicture.asset(
          AppIcons.close,
          width: 12,
          height: 12,
          colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
        ),
      ),
    );
  }
}
