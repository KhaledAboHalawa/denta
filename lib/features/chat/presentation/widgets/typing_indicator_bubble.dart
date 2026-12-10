import 'dart:math' as math;

import 'package:denta/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import 'chat_avatar.dart';

/// The patient's bubble with three dots that bounce one after another, shown
/// at the end of the conversation while they are typing.
class TypingIndicatorBubble extends StatefulWidget {
  const TypingIndicatorBubble({super.key, required this.patientAvatar});

  final String patientAvatar;

  @override
  State<TypingIndicatorBubble> createState() => _TypingIndicatorBubbleState();
}

class _TypingIndicatorBubbleState extends State<TypingIndicatorBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ChatAvatar(asset: widget.patientAvatar, size: 38),
        const SizedBox(width: 12),
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.primaryLight,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var i = 0; i < 3; i++)
                    _Dot(
                      color: colors.primary,
                      // Each dot is a little behind the one before it.
                      wave: math.sin(
                        ((_controller.value - i * 0.18) % 1.0) * math.pi,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color, required this.wave});

  final Color color;

  /// 0 at rest, 1 at the top of the bounce.
  final double wave;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Transform.translate(
        offset: Offset(0, -5 * wave),
        child: Opacity(
          opacity: 0.35 + 0.65 * wave,
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: const SizedBox(width: 8, height: 8),
          ),
        ),
      ),
    );
  }
}
