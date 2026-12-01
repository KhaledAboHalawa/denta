import 'dart:io';
import 'dart:math' as math;

import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'removable_chips.dart';

/// "Similar past cases": a dashed upload area, the chosen photos and the
/// privacy note. The upload area goes away once [isFull].
class CasePhotosSection extends StatelessWidget {
  const CasePhotosSection({
    super.key,
    required this.paths,
    required this.isFull,
    required this.onPick,
    required this.onRemove,
  });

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
            Text(l10n.requestCasePhotosLabel, style: context.text.bodyMedium),
            if (!isFull)
              _UploadArea(label: l10n.requestCasePhotosUpload, onTap: onPick),
            if (paths.isNotEmpty)
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (final path in paths)
                    _Thumbnail(path: path, onRemove: () => onRemove(path)),
                ],
              ),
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
                l10n.requestCasePhotosNote,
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

class _UploadArea extends StatelessWidget {
  const _UploadArea({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: CustomPaint(
        foregroundPainter: _DashedBorderPainter(color: colors.primary),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: colors.secondaryLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
                decoration: BoxDecoration(
                  color: colors.secondary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  AppIcons.image,
                  width: 17,
                  height: 17,
                  colorFilter: ColorFilter.mode(
                    colors.primary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  label,
                  style: context.text.labelDefault.copyWith(
                    color: colors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.path, required this.onRemove});

  final String path;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SizedBox(
      width: 72,
      height: 72,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                File(path),
                fit: BoxFit.cover,
                cacheWidth: 216,
                errorBuilder: (_, _, _) => Container(
                  color: colors.secondary,
                  child: Icon(Icons.image_outlined, color: colors.primary),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: 4,
            end: 4,
            child: RemoveDot(color: colors.secondaryLight, onTap: onRemove),
          ),
        ],
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color});

  final Color color;

  static const double _radius = 8;
  static const double _dash = 6;
  static const double _gap = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0.4, 0.4, size.width - 0.8, size.height - 0.8),
          const Radius.circular(_radius),
        ),
      );
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = math.min(distance + _dash, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += _dash + _gap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}
