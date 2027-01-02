/*
 Horizontal stories row. Change visibleCount to decide how many bubbles fit
 on screen at once (default 4). Bubble size is worked out from the screen
 width, so it fits every device. Extra stories scroll sideways.
 Ring and badge come from StoryItem.status.
 Your own story (StoryStatus.add) is not shown in this row. The list passed in
 is not changed.
*/
import 'package:bluenote/models/current_user.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/local_image.dart';
import 'package:material_ui/material_ui.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({
    super.key,
    required this.stories,
    this.visibleCount = 4,
    this.onStoryTap,
  });

  final List<StoryItem> stories;
  final int visibleCount;
  final ValueChanged<StoryItem>? onStoryTap;

  static const double _horizontalPadding = 20;
  static const double _verticalPadding = 12;
  static const double _spacing = 12;
  static const double _labelHeight = 18;
  static const double _labelGap = 6;

  @override
  Widget build(BuildContext context) {
    // A new list, so the original one stays complete for other screens.
    final visibleStories = stories
        .where((story) => story.status != StoryStatus.add)
        .toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final bubbleSize =
            (constraints.maxWidth -
                _horizontalPadding * 2 -
                _spacing * (visibleCount - 1)) /
            visibleCount;
        // Stays 18 for small and default text, grows for bigger text.
        final labelHeight =
            (MediaQuery.textScalerOf(context)
                        .clamp(maxScaleFactor: 1.3)
                        .scale(12) *
                    1.5)
                .clamp(_labelHeight, double.infinity);
        final sectionHeight =
            bubbleSize + _labelGap + labelHeight + _verticalPadding * 2;

        return Container(
          color: AppColors.offWhite,
          height: sectionHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: _horizontalPadding,
              vertical: _verticalPadding,
            ),
            itemCount: visibleStories.length,
            separatorBuilder: (_, _) => const SizedBox(width: _spacing),
            itemBuilder: (context, index) => _StoryBubble(
              story: visibleStories[index],
              size: bubbleSize,
              onTap: () => onStoryTap?.call(visibleStories[index]),
            ),
          ),
        );
      },
    );
  }
}

class _StoryBubble extends StatelessWidget {
  const _StoryBubble({
    required this.story,
    required this.size,
    required this.onTap,
  });

  final StoryItem story;
  final double size;
  final VoidCallback onTap;

  Color get _ringColor =>
      story.status == StoryStatus.live ? AppColors.storyLive : AppColors.button;

  IconData? get _badgeIcon {
    switch (story.status) {
      case StoryStatus.add:
        return Icons.add;
      case StoryStatus.live:
        return Icons.podcasts;
      case StoryStatus.follow:
        return Icons.person_add_alt_1;
      case StoryStatus.normal:
        return null;
    }
  }

  Widget _picture(String path) {
    return Image(
      image: imageProviderFor(path),
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        color: AppColors.chipBackground,
        child: const Icon(Icons.person, color: AppColors.hint),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: size,
                  height: size,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                    border: Border.all(color: _ringColor, width: 2.5),
                  ),
                  child: ClipOval(
                    child: SizedBox.expand(
                      child: story.status == StoryStatus.add
                          ? ValueListenableBuilder(
                              valueListenable: CurrentUser.avatar,
                              builder: (_, avatar, _) => _picture(avatar),
                            )
                          : _picture(story.imagePath),
                    ),
                  ),
                ),
                if (_badgeIcon != null)
                  Positioned(
                    right: -2,
                    bottom: -2,
                    child: _Badge(
                      icon: _badgeIcon!,
                      color: _ringColor,
                      size: size * 0.32,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: StoriesSection._labelGap),
            // Shrinks the name only if it is wider than the bubble.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                story.label,
                maxLines: 1,
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.3),
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.color, required this.size});

  final IconData icon;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 1.5),
      ),
      child: Icon(icon, color: AppColors.white, size: size * 0.6),
    );
  }
}
