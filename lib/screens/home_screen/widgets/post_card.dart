/*
 One feed post: header, image, like / comment / share / favourite row,
 comment line and "view all comments".
 It receives a PostItem and keeps only the like and favourite toggle in its
 own state for now. Callbacks (onLikeChanged etc.) are where an API call or a
 GetX controller will plug in later. Icon file names are in PostIcons, so
 they can be changed in one place.
*/
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class PostIcons {
  PostIcons._();

  static const heartFilled = 'assets/icons/heart_filled.svg';
  static const heartOutline = 'assets/icons/heart_outline.svg';
  static const comment = 'assets/icons/comment.svg';
  static const share = 'assets/icons/share.svg';
  static const starFilled = 'assets/icons/star_filled.svg';
  static const starOutline = 'assets/icons/star_outline.svg';
}

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.post,
    this.onProfileTap,
    this.onMoreTap,
    this.onLikeChanged,
    this.onFavoriteChanged,
    this.onCommentTap,
    this.onShareTap,
  });

  final PostItem post;
  final VoidCallback? onProfileTap;
  final VoidCallback? onMoreTap;
  final ValueChanged<bool>? onLikeChanged;
  final ValueChanged<bool>? onFavoriteChanged;
  final VoidCallback? onCommentTap;
  final VoidCallback? onShareTap;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late bool _isLiked;
  late int _likeCount;
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _syncWithPost();
  }

  @override
  void didUpdateWidget(covariant PostCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.post.id != widget.post.id) _syncWithPost();
  }

  void _syncWithPost() {
    _isLiked = widget.post.isLiked;
    _likeCount = widget.post.likeCount;
    _isFavorite = widget.post.isFavorite;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
    });
    widget.onLikeChanged?.call(_isLiked);
  }

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
    widget.onFavoriteChanged?.call(_isFavorite);
  }

  String _formatCount(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(post),
          AspectRatio(
            aspectRatio: 4 / 5,
            child: SizedBox.expand(child: AppImage(post.postImage)),
          ),
          _buildActions(post),
          _buildComment(post),
          Container(height: 4, color: AppColors.chipBackground),
        ],
      ),
    );
  }

  Widget _buildHeader(PostItem post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onProfileTap,
            child: Container(
              width: 40,
              height: 40,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  width: 2,
                ),
              ),
              child: ClipOval(child: AppImage(post.profileImage)),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${post.location} · ${post.timeAgo}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: widget.onMoreTap,
            color: AppColors.text,
            icon: const Icon(Icons.more_horiz),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(PostItem post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Row(
        children: [
          _ActionIcon(
            path: _isLiked ? PostIcons.heartFilled : PostIcons.heartOutline,
            onTap: _toggleLike,
          ),
          const SizedBox(width: 6),
          Text(
            _formatCount(_likeCount),
            style: TextStyle(
              color: _isLiked ? AppColors.likePink : AppColors.text,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 18),
          _ActionIcon(path: PostIcons.comment, onTap: widget.onCommentTap),
          const SizedBox(width: 6),
          Text(
            _formatCount(post.commentCount),
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 18),
          _ActionIcon(path: PostIcons.share, onTap: widget.onShareTap),
          const Spacer(),
          _ActionIcon(
            path: _isFavorite ? PostIcons.starFilled : PostIcons.starOutline,
            onTap: _toggleFavorite,
          ),
        ],
      ),
    );
  }

  Widget _buildComment(PostItem post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${post.commentUserName} ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                TextSpan(text: post.commentText),
              ],
            ),
            style: const TextStyle(
              color: AppColors.text,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: widget.onCommentTap,
            child: Text(
              'View all ${post.commentCount} comments',
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({required this.path, this.onTap});

  final String path;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: SvgPicture.asset(path, width: 24, height: 24),
      ),
    );
  }
}
