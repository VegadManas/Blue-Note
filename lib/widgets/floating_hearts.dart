/*
 Small hearts float upward and fade out continuously, like bubbles.
 Ignores touches so it can sit on top of a button.
*/

import 'dart:math' as math;

import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class FloatingHearts extends StatefulWidget {
  const FloatingHearts({
    super.key,
    this.enabled = true,
    this.width = 40,
    this.height = 48,
    this.count = 2,
    this.color = AppColors.likePink,
  });

  final bool enabled;
  final double width;
  final double height;
  final int count;
  final Color color;

  @override
  State<FloatingHearts> createState() => _FloatingHeartsState();
}

class _FloatingHeartsState extends State<FloatingHearts>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  );

  @override
  void initState() {
    super.initState();
    if (widget.enabled) _controller.repeat();
  }

  @override
  void didUpdateWidget(covariant FloatingHearts oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.enabled == oldWidget.enabled) return;

    widget.enabled ? _controller.repeat() : _controller.stop();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _heart(int i) {
    final t = (_controller.value + i / widget.count) % 1.0;

    final fadeIn = t < 0.15 ? t / 0.15 : 1.0;

    final x =
        widget.width / 2 +
        math.sin(t * 2 * math.pi + i * 2.1) * (widget.width / 3);

    final size = 16.0 + (i % 2) * 5;

    return Positioned(
      left: x - size / 2,
      bottom: t * (widget.height - 12),
      child: Opacity(
        opacity: ((1 - t) * fadeIn).clamp(0.0, 1.0),
        child: Icon(Icons.favorite, size: size, color: widget.color),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) {
      return SizedBox(width: widget.width, height: widget.height);
    }

    return IgnorePointer(
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, _) => Stack(
            clipBehavior: Clip.none,
            children: [for (var i = 0; i < widget.count; i++) _heart(i)],
          ),
        ),
      ),
    );
  }
}
