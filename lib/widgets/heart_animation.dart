import 'dart:math' as math;

import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class HeartAnimation extends StatelessWidget {
  const HeartAnimation({
    super.key,
    this.isRemoving = false,
    this.size = 96,
    this.color = AppColors.likePink,
    this.duration = const Duration(milliseconds: 900),
    this.removalDuration = const Duration(milliseconds: 600),
    this.startOffset = const Offset(-140, 180),
    this.endOffset = Offset.zero,
    this.tilt = 0.6,
    this.alignment = Alignment.center,
    this.flyCurve = Curves.easeOutCubic,
    this.verticalCurve = Curves.easeOutBack,
    this.removalCurve = Curves.easeInBack,
    this.fadeInDuration = 0.15,
    this.fadeOutDuration = 0.25,
    this.initialScale = 0.3,
    this.heartbeatScale = 0.2,
    this.removalScale = 0.7,
    this.heartbeatStart = 0.5,
    this.heartbeatDuration = 0.25,
    this.icon,
    this.onComplete,
  });

  final bool isRemoving;

  final double size;
  final Color color;

  final Duration duration;
  final Duration removalDuration;

  final Offset startOffset;
  final Offset endOffset;

  final double tilt;
  final Alignment alignment;

  final Curve flyCurve;
  final Curve verticalCurve;
  final Curve removalCurve;

  final double fadeInDuration;
  final double fadeOutDuration;

  final double initialScale;
  final double heartbeatScale;
  final double removalScale;

  final double heartbeatStart;
  final double heartbeatDuration;

  final Widget? icon;

  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: isRemoving ? removalDuration : duration,
        onEnd: onComplete,
        builder: (context, t, child) {
          final Offset offset;
          final double angle;
          final double scale;
          final double opacity;

          if (isRemoving) {
            final p = removalCurve.transform(t);

            offset = startOffset * p;
            angle = tilt * p;
            scale = 1 - (removalScale * p);

            opacity = ((1 - t) / 0.4).clamp(0.0, 1.0);
          } else {
            final fly = (t / heartbeatStart).clamp(0.0, 1.0);

            final beat = ((t - heartbeatStart) / heartbeatDuration).clamp(
              0.0,
              1.0,
            );

            final x = flyCurve.transform(fly);
            final y = verticalCurve.transform(fly);

            offset = Offset(
              startOffset.dx * (1 - x) + endOffset.dx * x,
              startOffset.dy * (1 - y) + endOffset.dy * y,
            );

            angle = tilt * (1 - y);

            scale =
                initialScale +
                (1 - initialScale) * y +
                (heartbeatScale * math.sin(math.pi * beat));

            opacity = math
                .min(t / fadeInDuration, (1 - t) / fadeOutDuration)
                .clamp(0.0, 1.0);
          }

          return Opacity(
            opacity: opacity,
            child: Transform.translate(
              offset: offset,
              child: Transform.rotate(
                angle: angle,
                child: Transform.scale(scale: scale, child: child),
              ),
            ),
          );
        },
        child: icon ?? Icon(Icons.favorite, size: size, color: color),
      ),
    );
  }
}
