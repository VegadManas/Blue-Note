/*
 One card in the Trends feed: image, title, author picture and name, heart
 and like count. isLarge only changes the image shape (3:4 tall or 1:1), the
 parent decides which one each card gets. Everything comes from TrendPost.
 Counts of 1000 or more are shown as 1.4k.
 Tapping the heart plays HeartAnimation over the image.
*/
import 'package:bluenote/models/trend_post.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/heart_animation.dart';
import 'package:material_ui/material_ui.dart';

class TrendPostCard extends StatefulWidget {
  const TrendPostCard({
    super.key,
    required this.post,
    required this.isLarge,
    this.onTap,
    this.onLikeTap,
  });

  final TrendPost post;
  final bool isLarge;
  final VoidCallback? onTap;
  final VoidCallback? onLikeTap;

  @override
  State<TrendPostCard> createState() => _TrendPostCardState();
}

class _TrendPostCardState extends State<TrendPostCard> {
  // A new number restarts the heart animation.
  int _heartBurst = 0;

  String _formatCount(int value) {
    if (value < 1000) return value.toString();
    final text = (value / 1000).toStringAsFixed(1);
    return '${text.endsWith('.0') ? text.substring(0, text.length - 2) : text}k';
  }

  void _toggleLike() {
    setState(() => _heartBurst++);
    widget.onLikeTap?.call();
  }

  void _openPost() {
    // Clears the old animation so it does not show again on return.
    setState(() => _heartBurst = 0);
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final likeColor = widget.post.isLiked
        ? AppColors.likePink
        : AppColors.black;

    return GestureDetector(
      onTap: _openPost,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.chipBorder.withValues(alpha: 0.5),
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: widget.isLarge ? 3 / 4 : 1,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppImage(widget.post.imagePath),

                  if (_heartBurst > 0)
                    IgnorePointer(
                      child: HeartAnimation(
                        key: ValueKey(_heartBurst),
                        isRemoving: !widget.post.isLiked,

                        // Same as PostCard, made smaller for this card.
                        size: 56,
                        color: AppColors.likePink,
                        duration: const Duration(milliseconds: 900),
                        removalDuration: const Duration(milliseconds: 600),
                        startOffset: const Offset(-70, 90),
                        endOffset: Offset.zero,
                        tilt: 0.6,
                        alignment: Alignment.center,
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.post.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 14,
                      height: 1.35,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      SizedBox(
                        width: 22,
                        height: 22,
                        child: ClipOval(
                          child: AppImage(widget.post.authorImage),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          widget.post.authorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.black,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: _toggleLike,
                        behavior: HitTestBehavior.opaque,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              widget.post.isLiked
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 18,
                              color: likeColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatCount(widget.post.likeCount),
                              style: TextStyle(
                                color: likeColor,
                                fontSize: 13,
                                fontWeight: widget.post.isLiked
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
