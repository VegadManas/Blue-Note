/*
 "Suggested Videos" block: a title row with a three dots button and a row of
 tall video cards that scrolls sideways. Each card has the video picture, a
 navy gradient over it (darker at the top and bottom, clear in the middle), the author (round picture and @name) and the
 caption with the time.
 Card size is worked out from the screen width so that two full cards fit and
 a thin piece of the third card peeks in at the right edge (like the design).
 Values to change:
 peek -> how many pixels of the next card show on the right (default 6)
 The card height follows the width (ratio is taken from the design).
 The parent passes the list and the tap callbacks.
*/
import 'package:bluenote/models/suggested_video.dart';
import 'package:bluenote/screens/home_screen/widgets/section_menu_button.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class SuggestedVideosSection extends StatelessWidget {
  const SuggestedVideosSection({
    super.key,
    required this.videos,
    this.title = 'Suggested Videos',
    this.peek = 6,
    this.onHideAll,
    this.onVideoTap,
  });

  final List<SuggestedVideo> videos;
  final String title;
  final double peek;
  final VoidCallback? onHideAll;
  final ValueChanged<SuggestedVideo>? onVideoTap;

  static const double _sidePadding = 16;
  static const double _gap = 8;
  static const double _heightPerWidth = 293 / 176;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth =
            (constraints.maxWidth - _sidePadding - _gap * 2 - peek) / 2;
        final cardHeight = cardWidth * _heightPerWidth;

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: const BoxDecoration(
            color: AppColors.white,
            border: Border.symmetric(
              horizontal: BorderSide(color: AppColors.chipBackground, width: 3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: _sidePadding),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        textScaler: MediaQuery.textScalerOf(context)
                            .clamp(maxScaleFactor: 1.3),
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SectionMenuButton(onHideAll: onHideAll),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: cardHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: _sidePadding),
                  itemCount: videos.length,
                  separatorBuilder: (_, _) => const SizedBox(width: _gap),
                  itemBuilder: (context, index) => _VideoCard(
                    video: videos[index],
                    width: cardWidth,
                    onTap: () => onVideoTap?.call(videos[index]),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _VideoCard extends StatelessWidget {
  const _VideoCard({
    required this.video,
    required this.width,
    required this.onTap,
  });

  final SuggestedVideo video;
  final double width;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: SizedBox(
          width: width,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppImage(video.thumbnailImage),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x8016122B), // top: 50%
                      Color(0x0016122B), // middle: clear
                      Color(0xE616122B), // bottom: 90%
                    ],
                    stops: [0, 0.5, 1],
                  ),
                ),
              ),
              Positioned(
                left: 10,
                right: 10,
                bottom: 12,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.white,
                              width: 1.5,
                            ),
                          ),
                          child: ClipOval(child: AppImage(video.authorImage)),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '@${video.authorName}',
                            textScaler: MediaQuery.textScalerOf(context)
                                .clamp(maxScaleFactor: 1.3),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: video.title),
                          TextSpan(
                            text: ' \u00B7 ${video.timeAgo}',
                            style: const TextStyle(color: Color(0xBFFFFFFF)),
                          ),
                        ],
                      ),
                      textScaler: MediaQuery.textScalerOf(context)
                          .clamp(maxScaleFactor: 1.3),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                        height: 1.3,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
