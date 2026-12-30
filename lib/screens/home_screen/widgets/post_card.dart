/*
 One feed post: header, image, actions, comments.
 Extras:
 isVideo   -> play button
 songTitle -> song chip
 isReel    -> tall 9:14 picture with a draggable progress bar (UI only)
 double tap on the picture -> like (never removes a like)
 three dots -> options bottom sheet (post_options_sheet.dart)
 audio     -> mute / unmute button

 Local state:
 like, favorite, follow, repost, mute.

 Callbacks can later connect to APIs or GetX controllers.
*/

import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/screens/home_screen/widgets/post_option.dart';
import 'package:bluenote/screens/home_screen/widgets/save_colletion_sheet.dart';

import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/follow_button.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class PostIcons {
  PostIcons._();

  static const heartFilled = 'assets/icons/heart_filled.svg';
  static const heartOutline = 'assets/icons/heart_outline.svg';
  static const comment = 'assets/icons/comment.svg';
  static const repost = 'assets/icons/repost.svg';
  static const reposted = 'assets/incons/reposted.svg';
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
    this.onOptionSelected,
    this.onFollowChanged,
    this.onLikeChanged,
    this.onFavoriteChanged,
    this.onMuteChanged,
    this.onCommentTap,
    this.onRepostTap,
    this.onRepostChanged,
    this.onShareTap,
    this.onSeek,
  });

  final PostItem post;
  final VoidCallback? onProfileTap;
  final VoidCallback? onMoreTap;
  final ValueChanged<PostOption>? onOptionSelected;
  final ValueChanged<bool>? onFollowChanged;
  final ValueChanged<bool>? onLikeChanged;
  final ValueChanged<bool>? onFavoriteChanged;
  final ValueChanged<bool>? onMuteChanged;
  final VoidCallback? onCommentTap;
  final VoidCallback? onRepostTap;
  final ValueChanged<bool>? onRepostChanged;
  final VoidCallback? onShareTap;

  // Reel progress from 0 (start) to 1 (end). Connect the video player here.
  final ValueChanged<double>? onSeek;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard>
    with AutomaticKeepAliveClientMixin {
  // Keeps likes, follows and progress when the post scrolls off screen.
  @override
  bool get wantKeepAlive => true;

  late bool _isLiked;
  late int _likeCount;
  late bool _isFavorite;
  late bool _isFollowing;
  late bool _isReposted;
  late int _repostCount;

  bool _isMuted = true;
  double _progress = 0;

  // Goes up on every double tap to replay the heart animation.
  int _heartBurst = 0;
  // Goes up on every favorite to replay the floating stars.
  int _starBurst = 0;
  // True while stars are dropping into the button on bookmark.
  bool _isStarDropping = false;
  // The folder this post is saved in.
  String _collectionId = defaultCollectionId;

  @override
  void initState() {
    super.initState();
    _syncWithPost();
  }

  @override
  void didUpdateWidget(covariant PostCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.post.id != widget.post.id) {
      _syncWithPost();
    }
  }

  void _syncWithPost() {
    _isLiked = widget.post.isLiked;
    _likeCount = widget.post.likeCount;
    _isFavorite = widget.post.isFavorite;
    _isFollowing = widget.post.isFollowing;

    _isReposted = false;
    _repostCount = widget.post.repostCount;

    _isMuted = true;
    _progress = 0;
    _heartBurst = 0;
    _starBurst = 0;
    _isStarDropping = false;
    _collectionId = defaultCollectionId;
  }

  void _toggleLike() {
    final nextLiked = !_isLiked;

    setState(() {
      _isLiked = nextLiked;
      _likeCount += nextLiked ? 1 : -1;

      _heartBurst++;
    });

    widget.onLikeChanged?.call(_isLiked);
  }

  // Double tap only adds a like. The heart button is the way to remove it.
  void _likeByDoubleTap() {
    final wasLiked = _isLiked;

    setState(() {
      _heartBurst++;
      if (!wasLiked) {
        _isLiked = true;
        _likeCount++;
      }
    });

    if (!wasLiked) widget.onLikeChanged?.call(true);
  }

  void _seek(double value) {
    setState(() => _progress = value);

    widget.onSeek?.call(value);
  }

  // Star tap: show the sheet first, then play the star animation.
  Future<void> _openSaveSheet() async {
    await showSaveCollectionSheet(
      postImage: widget.post.postImage,
      selectedId: _collectionId,
      onSelected: (id) => _collectionId = id,
    );
    // Lets the sheet finish sliding down.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    if (!mounted) return;

    _toggleFavorite();
    // Removed from saved: start again from the default folder next time.
    if (!_isFavorite) _collectionId = defaultCollectionId;
  }

  void _toggleFavorite() {
    final nextFavorite = !_isFavorite;
    setState(() {
      _isFavorite = nextFavorite;
      _starBurst++;
      _isStarDropping = nextFavorite;
    });

    widget.onFavoriteChanged?.call(_isFavorite);
  }

  void _toggleFollow() {
    setState(() => _isFollowing = !_isFollowing);

    widget.onFollowChanged?.call(_isFollowing);
  }

  void _toggleRepost() {
    setState(() {
      _isReposted = !_isReposted;
      _repostCount += _isReposted ? 1 : -1;
    });

    widget.onRepostChanged?.call(_isReposted);
    widget.onRepostTap?.call();
  }

  void _toggleMute() {
    setState(() => _isMuted = !_isMuted);

    widget.onMuteChanged?.call(_isMuted);
  }

  Future<void> _openOptions() async {
    widget.onMoreTap?.call();

    final option = await showPostOptionsSheet();
    if (!mounted || option == null) return;

    widget.onOptionSelected?.call(option);
  }

  String _formatCount(int value) => value.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );

  @override
  Widget build(BuildContext context) {
    super.build(context); // needed by AutomaticKeepAliveClientMixin
    final post = widget.post;

    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(post),
          _buildImage(post),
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
      child: GestureDetector(
        onTap: widget.onProfileTap,
        behavior: HitTestBehavior.opaque,
        child: Row(
          children: [
            Container(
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
                      color: AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${post.location} · ${post.timeAgo}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),
            FollowButton(isFollowing: _isFollowing, onTap: _toggleFollow),

            IconButton(
              onPressed: _openOptions,
              color: AppColors.black,
              icon: const Icon(Icons.more_horiz),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(PostItem post) {
    final hasAudio = post.isReel || post.isVideo || post.songTitle != null;

    return AspectRatio(
      aspectRatio: post.isReel ? 9 / 14 : 4 / 5,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Only the picture listens for double taps, so the buttons on top
          // of it still react at once.
          GestureDetector(
            onDoubleTap: _likeByDoubleTap,
            behavior: HitTestBehavior.opaque,
            child: AppImage(post.postImage),
          ),

          if (_heartBurst > 0)
            IgnorePointer(
              child: _HeartBurst(
                key: ValueKey(_heartBurst),
                isRemoving: !_isLiked,
              ),
            ),

          if (post.songTitle != null)
            Positioned(
              left: 12,
              top: 12,
              right: 70,
              child: Align(
                alignment: Alignment.centerLeft,
                child: _OverlayChip(
                  icon: Icons.music_note,
                  text: post.songTitle!,
                ),
              ),
            ),

          if (post.isVideo)
            const Positioned(
              right: 12,
              top: 12,
              child: _OverlayCircle(icon: Icons.play_arrow),
            ),

          if (hasAudio)
            Positioned(
              right: 12,
              // Sits higher on reels to leave room for the progress bar.
              bottom: post.isReel ? 22 : 12,
              child: GestureDetector(
                onTap: _toggleMute,
                child: _OverlayCircle(
                  icon: _isMuted ? Icons.volume_off : Icons.volume_up,
                ),
              ),
            ),

          if (post.isReel)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _ReelProgressBar(value: _progress, onChanged: _seek),
            ),
        ],
      ),
    );
  }

  Widget _buildActions(PostItem post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      // Counts follow the phone font size, up to 1.3x.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Row(
          children: [
            // Takes the free space, and shrinks only if the row is too wide.
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    // Like
                    _ActionIcon(
                      path: _isLiked
                          ? PostIcons.heartFilled
                          : PostIcons.heartOutline,
                      onTap: _toggleLike,
                    ),

                    const SizedBox(width: 6),

                    Text(
                      _formatCount(_likeCount),
                      style: TextStyle(
                        color: _isLiked ? AppColors.likePink : AppColors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Comment
                    _ActionIcon(
                      path: PostIcons.comment,
                      onTap: widget.onCommentTap,
                    ),

                    const SizedBox(width: 6),

                    _CountText(_formatCount(post.commentCount)),

                    const SizedBox(width: 16),

                    // Repost / Reposted
                    _ActionIcon(
                      path: _isReposted ? PostIcons.reposted : PostIcons.repost,
                      onTap: _toggleRepost,
                    ),

                    const SizedBox(width: 6),

                    _CountText(_formatCount(_repostCount)),

                    const SizedBox(width: 16),

                    // Share
                    _ActionIcon(
                      path: PostIcons.share,
                      onTap: widget.onShareTap,
                    ),

                    const SizedBox(width: 6),

                    _CountText(_formatCount(post.shareCount)),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Favorite, with stars floating down (add) or up (remove)
            Stack(
              clipBehavior: Clip.none,
              children: [
                _ActionIcon(
                  path: (_isFavorite && !_isStarDropping)
                      ? PostIcons.starFilled
                      : PostIcons.starOutline,
                  onTap: _openSaveSheet,
                ),
                if (_starBurst > 0)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: _FloatingStars(
                        key: ValueKey(_starBurst),
                        isAdding: _isFavorite,
                        onComplete: () {
                          if (!mounted) return;
                          setState(() => _isStarDropping = false);
                        },
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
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
              color: AppColors.black,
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

class _CountText extends StatelessWidget {
  const _CountText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.black,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

// Thin bar at the bottom of a reel. Its full width is the whole video.
// Tap or drag sideways to move backward and forward.
class _ReelProgressBar extends StatelessWidget {
  const _ReelProgressBar({required this.value, required this.onChanged});

  final double value;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        void seekTo(double dx) => onChanged((dx / width).clamp(0.0, 1.0));

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (details) => seekTo(details.localPosition.dx),
          onHorizontalDragStart: (details) => seekTo(details.localPosition.dx),
          onHorizontalDragUpdate: (details) => seekTo(details.localPosition.dx),
          // Taller than the visible line so a finger can catch it.
          child: SizedBox(
            height: 20,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Container(
                width: width,
                height: 3,
                color: const Color(0x66FFFFFF),
                alignment: Alignment.centerLeft,
                child: Container(
                  width: width * value,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.primary, AppColors.primary2],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HeartBurst extends StatelessWidget {
  const _HeartBurst({super.key, this.isRemoving = false});

  final bool isRemoving;

  // Start point (bottom-left of center) and tilt
  static const _startOffset = Offset(-140, 180);
  static const _tilt = 0.6; // radians, about 35°

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: isRemoving ? 600 : 900),
      builder: (context, t, child) {
        final Offset offset;
        final double angle;
        final double scale;
        final double opacity;

        if (isRemoving) {
          // Small lift first, then drops to bottom-left
          final p = Curves.easeInBack.transform(t);

          offset = _startOffset * p;
          angle = _tilt * p;
          scale = 1 - (0.7 * p);
          opacity = ((1 - t) / 0.4).clamp(0.0, 1.0);
        } else {
          // 0.0 - 0.5: fly in
          final fly = (t / 0.5).clamp(0.0, 1.0);
          // 0.5 - 0.75: heartbeat
          final beat = ((t - 0.5) / 0.25).clamp(0.0, 1.0);

          final x = Curves.easeOutCubic.transform(fly);
          final y = Curves.easeOutBack.transform(fly);

          // Different curves for x and y create the arc
          offset = Offset(_startOffset.dx * (1 - x), _startOffset.dy * (1 - y));
          angle = _tilt * (1 - y);
          scale = 0.3 + (0.7 * y) + (0.2 * math.sin(math.pi * beat));
          // Quick fade in, fade out at the end
          opacity = math.min(t / 0.15, (1 - t) / 0.25).clamp(0.0, 1.0);
        }

        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: offset,
            child: Transform.rotate(
              angle: angle,
              child: Transform.scale(scale: scale, child: child),
            ),
          ),
        );
      },
      child: const Center(
        child: Icon(Icons.favorite, size: 96, color: AppColors.likePink),
      ),
    );
  }
}

// Small stars that float down when bookmarking and up when unbookmarking.
class _FloatingStars extends StatelessWidget {
  const _FloatingStars({super.key, required this.isAdding, this.onComplete});

  final bool isAdding;
  final VoidCallback? onComplete;
  static const _count = 4;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 400),
      onEnd: onComplete,
      builder: (context, t, _) => Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [for (var i = 0; i < _count; i++) _star(i, t)],
      ),
    );
  }

  Widget _star(int i, double t) {
    final p = ((t - i * 0.02) / 0.8).clamp(0.0, 1.0);
    if (p == 0 || p == 1) return const SizedBox.shrink();

    final motion = isAdding ? 1 - p : p;
    final dir = i.isEven ? 1.0 : -1.0;
    final amp = 5.0 + (i % 3) * 3.0;
    final freq = 1.2 + (i % 2) * 0.6;
    final dx = math.sin(motion * math.pi * freq + i * 1.3) * amp * dir;
    final dy = -Curves.easeOut.transform(motion) * (50 + i % 3 * 15);
    final size = 12.0 + i % 3 * 4;
    final opacity = isAdding ? (p * 4).clamp(0.0, 1.0) : 1 - p;
    final scale = !isAdding && p > 0.65 ? 1.0 + ((p - 0.65) / 0.35) * 1.2 : 1.0;

    return Transform.translate(
      offset: Offset(dx, dy),
      child: Opacity(
        opacity: opacity,
        child: Transform.scale(
          scale: scale,
          child: SvgPicture.asset(
            PostIcons.starFilled,
            width: size,
            height: size,
          ),
        ),
      ),
    );
  }
}

class _OverlayCircle extends StatelessWidget {
  const _OverlayCircle({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: const BoxDecoration(
        color: Color(0x99000000),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.white, size: 20),
    );
  }
}

class _OverlayChip extends StatelessWidget {
  const _OverlayChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0x99000000),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.white, size: 14),

          const SizedBox(width: 4),

          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
