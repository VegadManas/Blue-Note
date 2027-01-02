import 'package:bluenote/screens/home_screen/widgets/post_card.dart';
import 'package:bluenote/models/post_view_state.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/repost_button.dart';
import 'package:bluenote/widgets/star_animation.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:material_ui/material_ui.dart';

/// The column of buttons on the right side.
class ReelsPostActions extends StatelessWidget {
  const ReelsPostActions({
    super.key,
    required this.view,
    required this.starBurst,
    required this.isStarDropping,
    required this.onLike,
    required this.onFavorite,
    required this.onRepost,
    required this.onStarAnimationEnd,
    this.onComment,
    this.onShare,
  });

  final PostViewState view;
  final int starBurst;
  final bool isStarDropping;
  final VoidCallback onLike;
  final VoidCallback onFavorite;
  final VoidCallback onRepost;
  final VoidCallback onStarAnimationEnd;
  final VoidCallback? onComment;
  final VoidCallback? onShare;

  // 12400 -> 12.4k, 3840 -> 3,840
  String _format(int value) {
    if (value >= 10000) return '${(value / 1000).toStringAsFixed(1)}k';
    return value.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
  }

  // The saved number, plus or minus the user's own star.
  int get _favoriteCount {
    var count = view.post.favoriteCount;
    if (view.isFavorite && !view.post.isFavorite) count++;
    if (!view.isFavorite && view.post.isFavorite) count--;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final showFilledStar = view.isFavorite && !isStarDropping;

    return SizedBox(
      width: 52,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _button(
            icon: _icon(
              view.isLiked ? PostIcons.heartFilled : PostIcons.heartOutline,
              color: view.isLiked ? null : AppColors.white,
            ),
            count: _format(view.likeCount),
            onTap: onLike,
          ),
          _button(
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                _icon(
                  showFilledStar ? PostIcons.starFilled : PostIcons.starOutline,
                  color: showFilledStar ? null : AppColors.white,
                ),
                if (starBurst > 0)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: StarAnimation(
                        key: ValueKey(starBurst),
                        isAdding: view.isFavorite,
                        onComplete: onStarAnimationEnd,
                      ),
                    ),
                  ),
              ],
            ),
            count: _format(_favoriteCount),
            onTap: onFavorite,
          ),
          _button(
            icon: _icon(PostIcons.comment, color: AppColors.white),
            count: _format(view.post.commentCount),
            onTap: onComment,
          ),
          _button(
            icon: RepostAnimation(
              key: ValueKey(view.post.id),
              isReposted: view.isReposted,
              onChanged: (_) => onRepost(),
              size: 26,
              padding: EdgeInsets.zero,
              color: AppColors.white,
              repostedColor: null,
            ),
            count: _format(view.repostCount),
          ),
          _button(
            icon: _icon(PostIcons.share, color: AppColors.white),
            count: _format(view.post.shareCount),
            onTap: onShare,
          ),
        ],
      ),
    );
  }

  Widget _icon(String path, {Color? color}) {
    return SvgPicture.asset(
      path,
      width: 26,
      height: 26,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(color, BlendMode.srcIn),
    );
  }

  Widget _button({required Widget icon, String? count, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          children: [
            icon,
            if (count != null) ...[
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  count,
                  style: const TextStyle(color: AppColors.white, fontSize: 12),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
