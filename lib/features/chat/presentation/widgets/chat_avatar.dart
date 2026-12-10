import 'package:denta/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Round avatar from an asset, on the light primary background.
class ChatAvatar extends StatelessWidget {
  const ChatAvatar({super.key, required this.asset, required this.size});

  final String asset;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: ColoredBox(
          color: context.appColors.primaryLight,
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
      ),
    );
  }
}
