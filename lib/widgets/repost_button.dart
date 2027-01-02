/*
 Repost button that spins once and swaps between the two repost icons.
 Use it on any screen.

 isReposted -> the state to start with. If the parent changes it later, the
               icon follows (without spinning).
 onChanged  -> called on every tap with the new state.
 size       -> icon width and height.
 color / repostedColor -> optional tint, e.g. white on a dark screen.
               null keeps the colours inside the SVG file.
*/
import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class RepostAnimation extends StatefulWidget {
  const RepostAnimation({
    super.key,
    this.isReposted = false,
    this.onChanged,
    this.size = 24,
    this.color,
    this.repostedColor,
    this.padding = const EdgeInsets.all(2),
    this.duration = const Duration(milliseconds: 450),
    this.curve = Curves.easeInOut,
  });

  final bool isReposted;
  final ValueChanged<bool>? onChanged;

  final double size;
  final Color? color;
  final Color? repostedColor;

  // Extra space around the icon that can also be tapped.
  final EdgeInsets padding;

  final Duration duration;
  final Curve curve;

  static const repostIcon = 'assets/icons/repost.svg';
  static const repostedIcon = 'assets/icons/reposted.svg';

  @override
  State<RepostAnimation> createState() => _RepostAnimationState();
}

class _RepostAnimationState extends State<RepostAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  late bool _isReposted = widget.isReposted;

  @override
  void didUpdateWidget(covariant RepostAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.duration = widget.duration;

    // Changed by the parent (not by a tap here): show it straight away.
    if (oldWidget.isReposted != widget.isReposted &&
        widget.isReposted != _isReposted) {
      _controller.reset();
      _isReposted = widget.isReposted;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    // Taps during a spin are ignored, so the animation never jumps.
    if (_controller.isAnimating) return;

    setState(() => _isReposted = !_isReposted);
    _controller.forward(from: 0);
    widget.onChanged?.call(_isReposted);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: _isReposted,
      label: 'Repost',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggle,
        child: Padding(
          padding: widget.padding,
          child: SizedBox.square(
            dimension: widget.size,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, _) {
                final turn = widget.curve.transform(_controller.value);

                // First half of the spin still shows the old icon.
                final firstHalf = _controller.isAnimating && turn < 0.5;
                final showReposted = firstHalf ? !_isReposted : _isReposted;

                // Repost spins one way, undo spins the other way.
                final direction = _isReposted ? 1 : -1;

                return Transform.rotate(
                  angle: direction * turn * 2 * math.pi,
                  // Both icons are loaded from the start, so the swap never
                  // shows an empty frame.
                  child: IndexedStack(
                    index: showReposted ? 1 : 0,
                    children: [
                      _icon(RepostAnimation.repostIcon, widget.color),
                      _icon(RepostAnimation.repostedIcon, widget.repostedColor),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _icon(String path, Color? color) {
    return SvgPicture.asset(
      path,
      width: widget.size,
      height: widget.size,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}
