import 'package:cached_network_image/cached_network_image.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Rounded photo from a URL that fills the space it is given.
class NetworkPhoto extends StatelessWidget {
  const NetworkPhoto({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final placeholder = ColoredBox(color: colors.secondary);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: CachedNetworkImage(
        imageUrl: url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (_, _) => placeholder,
        errorWidget: (_, _, _) => ColoredBox(
          color: colors.secondary,
          child: Icon(Icons.image_outlined, color: colors.primary),
        ),
      ),
    );
  }
}
