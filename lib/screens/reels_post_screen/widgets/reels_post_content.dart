import 'dart:ui' show PointerDeviceKind;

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
    this.images = const [],
  });

  final String image;
  final bool isReel;
  final bool isLiked;
  final int heartBurst;
  final VoidCallback onDoubleTap;
  final bool hasPlayButton;
  final List<String> images; // more than one: swipe sideways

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
              child: AspectRatio(
                aspectRatio: 1,
                child: images.length > 1
                    ? _PhotoSwiper(images: images, first: image)
                    : AppImage(image),
              ),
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

// Sideways pages of photos with a "2 / 4" counter.
class _PhotoSwiper extends StatefulWidget {
  const _PhotoSwiper({required this.images, required this.first});

  final List<String> images;
  final String first;

  @override
  State<_PhotoSwiper> createState() => _PhotoSwiperState();
}

class _PhotoSwiperState extends State<_PhotoSwiper> {
  late int _index = widget.images
      .indexOf(widget.first)
      .clamp(0, widget.images.length - 1);
  late final PageController _controller = PageController(initialPage: _index);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Lets a mouse drag swipe too (Chrome and desktop).
        ScrollConfiguration(
          behavior: ScrollConfiguration.of(context)
              .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
          child: PageView(
            controller: _controller,
            onPageChanged: (index) => setState(() => _index = index),
            children: [for (final image in widget.images) AppImage(image)],
          ),
        ),
        Positioned(
          top: 12,
          right: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '${_index + 1} / ${widget.images.length}',
              style: const TextStyle(color: AppColors.white, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}
