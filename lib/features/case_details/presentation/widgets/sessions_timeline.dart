import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/features/case_details/domain/entities/case_session_entity.dart';
import 'package:denta/features/case_details/domain/entities/case_session_status.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'network_photo.dart';

/// "Sessions" tab: the case's sessions, newest first, on a vertical rail.
class SessionsTimeline extends StatelessWidget {
  const SessionsTimeline({super.key, required this.sessions});

  final List<CaseSessionEntity> sessions;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (index, session) in sessions.indexed)
          _TimelineRow(
            session: session,
            isLast: index == sessions.length - 1,
          ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.session, required this.isLast});

  final CaseSessionEntity session;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final completed = session.status == CaseSessionStatus.completed;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                _Marker(completed: completed),
                if (!isLast) ...[
                  const SizedBox(height: 4),
                  const Expanded(child: _DashedLine()),
                  const SizedBox(height: 4),
                ],
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: _SessionCard(session: session),
            ),
          ),
        ],
      ),
    );
  }
}

/// Two soft rings around the session number; a completed session also gets
/// a gradient check mark.
class _Marker extends StatelessWidget {
  const _Marker({required this.completed});

  final bool completed;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primaryActive.withValues(alpha: 0.1),
                width: 0.9,
              ),
            ),
          ),
          Container(
            width: 37,
            height: 37,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primaryActive.withValues(alpha: 0.2),
                width: 0.9,
              ),
            ),
          ),
          Container(
            width: 33.3,
            height: 33.3,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.primaryActive.withValues(alpha: 0.3),
            ),
          ),
          if (completed)
            Container(
              width: 21,
              height: 21,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: colors.dentaGradient,
              ),
              child: SvgPicture.asset(
                AppIcons.check,
                width: 12,
                height: 12,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  const _SessionCard({required this.session});

  final CaseSessionEntity session;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final locale = Localizations.localeOf(context).toString();
    final scheduled = session.status == CaseSessionStatus.scheduled;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 16),
      decoration: BoxDecoration(
        color: scheduled ? colors.secondaryLight : null,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.primaryActive, width: 0.9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.sessionTitle(session.number),
                style: context.text.labelDefault,
              ),
              Text(
                scheduled
                    ? l10n.sessionScheduled
                    : DateFormat.MMMd(locale).format(session.date),
                style: context.text.captionDefault.copyWith(
                  color: scheduled ? colors.primary : colors.info,
                ),
              ),
            ],
          ),
          if (session.note.isNotEmpty)
            Text(
              session.note,
              style: context.text.captionDefault.copyWith(color: colors.info),
            ),
          if (session.photoUrls.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final url in session.photoUrls)
                  SizedBox(
                    width: 130,
                    height: 78,
                    child: NetworkPhoto(url: url),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DashedLine extends StatelessWidget {
  const _DashedLine();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(2, double.infinity),
      painter: _DashedLinePainter(color: context.appColors.primary),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  const _DashedLinePainter({required this.color});

  final Color color;

  static const double _dash = 4;
  static const double _gap = 4;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final x = size.width / 2;

    for (var y = 0.0; y < size.height; y += _dash + _gap) {
      final end = y + _dash > size.height ? size.height : y + _dash;
      canvas.drawLine(Offset(x, y), Offset(x, end), paint);
    }
  }

  @override
  bool shouldRepaint(_DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
