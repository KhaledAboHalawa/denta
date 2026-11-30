import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/app_icons.dart';

/// "How It Works": three steps (request a case, get matched, meet your
/// patient) joined by dashed lines. Shown when there are no pending matches.
class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  static const double _iconSize = 33;
  static const double _circlePadding = 13;
  static const double _circleSize = _iconSize + _circlePadding * 2;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16,
        children: [
          Text(l10n.howItWorksTitle, style: context.text.bodyMedium),
          LayoutBuilder(
            builder: (context, constraints) {
              // The three steps share the width equally; each dashed line
              // runs from the edge of one circle to the edge of the next.
              final stepWidth = constraints.maxWidth / 3;
              final lineWidth = stepWidth - _circleSize;

              return Stack(
                children: [
                  for (var i = 0; i < 2; i++)
                    PositionedDirectional(
                      start: stepWidth * i + (stepWidth + _circleSize) / 2,
                      top: _circleSize / 2 - 0.5,
                      width: lineWidth,
                      child: const _DashedLine(),
                    ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _Step(
                          icon: AppIcons.newspaper,
                          label: l10n.howItWorksRequestCase,
                        ),
                      ),
                      Expanded(
                        child: _Step(
                          icon: AppIcons.sparkles,
                          label: l10n.howItWorksGetMatched,
                        ),
                      ),
                      Expanded(
                        child: _Step(
                          icon: AppIcons.users,
                          label: l10n.howItWorksMeetPatient,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      spacing: 8,
      children: [
        Container(
          padding: const EdgeInsets.all(HowItWorksSection._circlePadding),
          decoration: BoxDecoration(
            color: colors.primaryLight,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            icon,
            width: HowItWorksSection._iconSize,
            height: HowItWorksSection._iconSize,
            colorFilter: ColorFilter.mode(colors.primary, BlendMode.srcIn),
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: context.text.labelDefault.copyWith(color: colors.primary),
        ),
      ],
    );
  }
}

class _DashedLine extends StatelessWidget {
  const _DashedLine();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 1,
      child: CustomPaint(
        painter: _DashedLinePainter(color: context.appColors.secondaryHover),
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});

  final Color color;

  static const double _dash = 2;
  static const double _gap = 2;
  static const double _strokeWidth = 0.8;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = _strokeWidth
      ..strokeCap = StrokeCap.round;
    final y = size.height / 2;

    for (var x = 0.0; x < size.width; x += _dash + _gap) {
      final end = x + _dash > size.width ? size.width : x + _dash;
      canvas.drawLine(Offset(x, y), Offset(end, y), paint);
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
