import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../utils/chat_attachment_picker.dart';

/// Asks where the attachment comes from. Resolves to null if dismissed.
Future<AttachmentSource?> showAttachmentSheet(BuildContext context) {
  return showModalBottomSheet<AttachmentSource>(
    context: context,
    showDragHandle: true,
    backgroundColor: context.appColors.background,
    builder: (_) => const _AttachmentSheet(),
  );
}

class _AttachmentSheet extends StatelessWidget {
  const _AttachmentSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _Option(
              icon: AppIcons.camera,
              label: l10n.chatAttachCamera,
              source: AttachmentSource.camera,
            ),
            _Option(
              icon: AppIcons.image,
              label: l10n.chatAttachGallery,
              source: AttachmentSource.gallery,
            ),
            _Option(
              icon: AppIcons.fileText,
              label: l10n.chatAttachDocument,
              source: AttachmentSource.document,
            ),
          ],
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.icon,
    required this.label,
    required this.source,
  });

  final String icon;
  final String label;
  final AttachmentSource source;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => Navigator.of(context).pop(source),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.secondaryLight,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                icon,
                width: 22,
                height: 22,
                colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
              ),
            ),
            const SizedBox(width: 16),
            Text(label, style: context.text.bodyMedium),
          ],
        ),
      ),
    );
  }
}
