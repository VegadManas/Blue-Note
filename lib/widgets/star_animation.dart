import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class StarAnimation extends StatelessWidget {
  const StarAnimation({
    super.key,
    required this.isAdding,
    this.count = 4,
    this.duration = const Duration(milliseconds: 400),
    this.starSize = 12,
    this.sizeVariation = 4,
    this.maxDistance = 50,
    this.horizontalSpread = 5,
    this.horizontalSpreadStep = 3,
    this.frequency = 1.2,
    this.frequencyVariation = 0.6,
    this.staggerDelay = 0.02,
    this.animationProgress = 0.8,
    this.fadeInMultiplier = 4,
    this.starAsset = 'assets/icons/star_filled.svg',
    this.alignment = Alignment.center,
    this.movementCurve = Curves.easeOut,
    this.iconBuilder,
    this.onComplete,
  });

  final bool isAdding;

  final int count;
  final Duration duration;

  final double starSize;
  final double sizeVariation;

  final double maxDistance;

  final double horizontalSpread;
  final double horizontalSpreadStep;

  final double frequency;
  final double frequencyVariation;

  final double staggerDelay;
  final double animationProgress;
  final double fadeInMultiplier;

  final String starAsset;

  final Alignment alignment;
  final Curve movementCurve;

  final Widget Function(int index, double size)? iconBuilder;

  final VoidCallback? onComplete;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: duration,
        onEnd: onComplete,
        builder: (context, t, _) {
          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [for (var i = 0; i < count; i++) _buildStar(i, t)],
          );
        },
      ),
    );
  }

  Widget _buildStar(int index, double t) {
    final p = ((t - index * staggerDelay) / animationProgress).clamp(0.0, 1.0);

    if (p == 0 || p == 1) {
      return const SizedBox.shrink();
    }

    final motion = isAdding ? 1 - p : p;

    final direction = index.isEven ? 1.0 : -1.0;

    final amplitude = horizontalSpread + (index % 3) * horizontalSpreadStep;

    final waveFrequency = frequency + (index % 2) * frequencyVariation;

    final dx =
        math.sin(motion * math.pi * waveFrequency + index * 1.3) *
        amplitude *
        direction;

    final dy =
        -movementCurve.transform(motion) * (maxDistance + (index % 3) * 15);

    final currentSize = starSize + (index % 3) * sizeVariation;

    final opacity = isAdding ? (p * fadeInMultiplier).clamp(0.0, 1.0) : 1 - p;

    final scale = !isAdding && p > 0.65 ? 1.0 + ((p - 0.65) / 0.35) * 1.2 : 1.0;

    return Transform.translate(
      offset: Offset(dx, dy),
      child: Opacity(
        opacity: opacity,
        child: Transform.scale(
          scale: scale,
          child:
              iconBuilder?.call(index, currentSize) ??
              SvgPicture.asset(
                starAsset,
                width: currentSize,
                height: currentSize,
              ),
        ),
      ),
    );
  }
}
