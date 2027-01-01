import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class FollowButton extends StatelessWidget {
  const FollowButton({
    super.key,
    required this.isFollowing,
    required this.onTap,
    this.height = 30,
    this.fontSize = 13,
    this.horizontalPadding = 17,
  });

  final bool isFollowing;
  final VoidCallback? onTap;
  final double height;
  final double fontSize;
  final double horizontalPadding;

  static const _gradient = LinearGradient(
    colors: [AppColors.primary, AppColors.primary2],
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      // The whole button is tappable, also the see-through part.
      behavior: HitTestBehavior.opaque,
      child: isFollowing
          ? CustomPaint(
              // Draws only the border, so the inside stays transparent.
              painter: const _GradientBorderPainter(_gradient),
              child: Container(
                height: height,
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding + 1.3,
                ),
                alignment: Alignment.center,
                child: ShaderMask(
                  shaderCallback: (bounds) => _gradient.createShader(bounds),
                  child: Text(
                    'Following',
                    textScaler: MediaQuery.textScalerOf(context)
                        .clamp(maxScaleFactor: 1.3),
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: fontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
          : Container(
              height: height,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: _gradient,
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: Text(
                'Follow',
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.3),
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
    );
  }
}

// A pill-shaped outline filled with a gradient.
class _GradientBorderPainter extends CustomPainter {
  const _GradientBorderPainter(this.gradient);

  final Gradient gradient;

  static const double _width = 1.3;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _width
      ..shader = gradient.createShader(rect);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect.deflate(_width / 2),
        Radius.circular(size.height / 2),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(_GradientBorderPainter oldDelegate) =>
      oldDelegate.gradient != gradient;
}
