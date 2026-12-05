import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/core/widgets/case_photos_grid.dart';
import 'package:denta/core/widgets/upload_drop_zone.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Photos field: a label, the upload area, the chosen photos and the privacy
/// note. The upload area goes away once [isFull].
class CasePhotosSection extends StatelessWidget {
  const CasePhotosSection({
    super.key,
    required this.label,
    required this.uploadLabel,
    required this.paths,
    required this.isFull,
    required this.onPick,
    required this.onRemove,
  });

  final String label;
  final String uploadLabel;
  final List<String> paths;
  final bool isFull;
  final VoidCallback onPick;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            Text(label, style: context.text.bodyMedium),
            if (!isFull)
              UploadDropZone(
                iconAsset: AppIcons.image,
                label: uploadLabel,
                onTap: onPick,
              ),
            if (paths.isNotEmpty)
              CasePhotosGrid(paths: paths, onRemove: onRemove),
          ],
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 4,
          children: [
            SvgPicture.asset(
              AppIcons.shieldAlert,
              width: 17,
              height: 17,
              colorFilter: ColorFilter.mode(colors.infoDark, BlendMode.srcIn),
            ),
            Expanded(
              child: Text(
                l10n.photosPrivacyNote,
                style: context.text.captionDefault.copyWith(
                  color: colors.infoDark,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
