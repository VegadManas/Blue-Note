import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/heart_animation.dart';
import 'package:material_ui/material_ui.dart';

/// The photo area. Reel: the photo fills the screen.
/// Post: a square photo on a soft background.
class ReelsPostContent extends StatelessWidget {
  const ReelsPostContent({
    super.key,
    required this.image,
    required this.isReel,
    required this.isLiked,
    required this.heartBurst,
    required this.onDoubleTap,
    this.hasPlayButton = false,
  });

  final String image;
  final bool isReel;
  final bool isLiked;
  final int heartBurst;
  final VoidCallback onDoubleTap;
  final bool hasPlayButton;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: onDoubleTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (isReel) ...[
            AppImage(image),

            // Darkens the bottom so the white text is easy to read.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.black.withValues(alpha: 0),
                    AppColors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
          ] else ...[
            _buildPostBackground(),
            Align(
              alignment: const Alignment(0, -0.26),
              child: AspectRatio(aspectRatio: 1, child: AppImage(image)),
            ),
          ],

          // Center play button.
          if (hasPlayButton)
            const Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Color(0x66000000),
                  shape: BoxShape.circle,
                ),
                child: SizedBox(
                  width: 64,
                  height: 64,
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: AppColors.white,
                    size: 42,
                  ),
                ),
              ),
            ),

          // Like animation.
          if (heartBurst > 0)
            IgnorePointer(
              child: Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(3.141592653589793),
                child: HeartAnimation(
                  key: ValueKey(heartBurst),
                  isRemoving: !isLiked,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Light at the top, darker towards the bottom.
  Widget _buildPostBackground() {
    final bottom = Color.alphaBlend(
      AppColors.black.withValues(alpha: 0.45),
      Color.alphaBlend(
        AppColors.primary.withValues(alpha: 0.2),
        AppColors.offWhite,
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.2, 0.65, 1],
          colors: [
            AppColors.offWhite,
            Color.alphaBlend(
              AppColors.black.withValues(alpha: 0.3),
              AppColors.offWhite,
            ),
            bottom,
          ],
        ),
      ),
    );
  }
}
