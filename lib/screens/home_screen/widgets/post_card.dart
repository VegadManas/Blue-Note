import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/screens/home_screen/widgets/post_option.dart';
import 'package:bluenote/screens/home_screen/widgets/save_colletion_sheet.dart';
import 'package:bluenote/models/post_view_state.dart';

import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/follow_button.dart';
import 'package:bluenote/widgets/heart_animation.dart';
import 'package:bluenote/widgets/star_animation.dart';
import 'package:bluenote/widgets/share_sheet.dart';

import 'package:flutter/gestures.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
    this.onOpenPost,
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

  final ValueChanged<double>? onSeek;

  // Opens the detail screen. The Future finishes when that screen closes.
  final Future<void> Function()? onOpenPost;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  // Like, star, follow and repost live in one shared object per post, so the
  // detail screen sees the same values.
  late PostViewState _view;

  bool get _isLiked => _view.isLiked;
  set _isLiked(bool value) => _view.isLiked = value;

  int get _likeCount => _view.likeCount;
  set _likeCount(int value) => _view.likeCount = value;

  bool get _isFavorite => _view.isFavorite;
  set _isFavorite(bool value) => _view.isFavorite = value;

  bool get _isFollowing => _view.isFollowing;
  set _isFollowing(bool value) => _view.isFollowing = value;

  bool get _isReposted => _view.isReposted;
  set _isReposted(bool value) => _view.isReposted = value;

  int get _repostCount => _view.repostCount;
  set _repostCount(int value) => _view.repostCount = value;

  String get _collectionId => _view.collectionId;
  set _collectionId(String value) => _view.collectionId = value;

  bool _isMuted = true;
  double _progress = 0;

  int _heartBurst = 0;
  int _starBurst = 0;

  bool _isStarDropping = false;

  // Caption: false = one line, true = full text. Each card has its own.
  bool _isCaptionExpanded = false;

  // Makes the "Read less" words inside the caption tappable.
  late final TapGestureRecognizer _readLessTap = TapGestureRecognizer()
    ..onTap = _toggleCaption;

  @override
  void initState() {
    super.initState();
    _syncWithPost();
  }

  @override
  void dispose() {
    _readLessTap.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant PostCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.post.id != widget.post.id) {
      _syncWithPost();
    }
  }

  void _syncWithPost() {
    _view = PostViewState.of(widget.post);

    _isMuted = true;
    _progress = 0;

    _heartBurst = 0;
    _starBurst = 0;

    _isStarDropping = false;
    _isCaptionExpanded = false;
  }

  void _toggleCaption() {
    setState(() => _isCaptionExpanded = !_isCaptionExpanded);
  }

  // Opens the existing share sheet with this post's picture.
  Future<void> _openShareSheet() async {
    widget.onShareTap?.call();
    await showShareSheet(context, widget.post.postImage);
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

  // Double tap only adds a like.
  void _likeByDoubleTap() {
    final wasLiked = _isLiked;

    setState(() {
      _heartBurst++;

      if (!wasLiked) {
        _isLiked = true;
        _likeCount++;
      }
    });

    if (!wasLiked) {
      widget.onLikeChanged?.call(true);
    }
  }

  void _seek(double value) {
    setState(() => _progress = value);
    widget.onSeek?.call(value);
  }

  Future<void> _openSaveSheet() async {
    final wasSaved = _isFavorite;
    final oldId = _collectionId;
    String? picked;

    await showSaveCollectionSheet(
      postImage: widget.post.postImage,
      selectedId: oldId,
      isRemoving: wasSaved,
      onSelected: (id) => picked = id,
    );

    // Closed without choosing: nothing changes.
    if (picked == null) return;

    final removing = wasSaved && picked == oldId;
    _collectionId = removing ? defaultCollectionId : picked!;

    // Moved to another collection: the star stays filled.
    if (wasSaved && !removing) return;

    await Future<void>.delayed(const Duration(milliseconds: 200));

    if (!mounted) return;

    _toggleFavorite();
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

  // Opens the detail screen, then redraws with what changed there.
  Future<void> _openPost() async {
    final wasLiked = _isLiked;
    final wasFavorite = _isFavorite;
    final wasFollowing = _isFollowing;
    final wasReposted = _isReposted;

    await widget.onOpenPost!();

    if (!mounted) return;

    // Clears old animations so they do not show again.
    setState(() {
      _heartBurst = 0;
      _starBurst = 0;
      _isStarDropping = false;
    });

    if (_isLiked != wasLiked) widget.onLikeChanged?.call(_isLiked);
    if (_isFavorite != wasFavorite) {
      widget.onFavoriteChanged?.call(_isFavorite);
    }
    if (_isFollowing != wasFollowing) {
      widget.onFollowChanged?.call(_isFollowing);
    }
    if (_isReposted != wasReposted) {
      widget.onRepostChanged?.call(_isReposted);
    }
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
    super.build(context);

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
          GestureDetector(
            onTap: widget.onOpenPost == null ? null : _openPost,
            onDoubleTap: _likeByDoubleTap,
            behavior: HitTestBehavior.opaque,
            child: AppImage(post.postImage),
          ),

          if (_heartBurst > 0)
            IgnorePointer(
              child: HeartAnimation(
                key: ValueKey(_heartBurst),
                isRemoving: !_isLiked,

                // Original PostCard animation settings.
                size: 96,
                color: AppColors.likePink,
                duration: const Duration(milliseconds: 900),
                removalDuration: const Duration(milliseconds: 600),
                startOffset: const Offset(-140, 180),
                endOffset: Offset.zero,
                tilt: 0.6,
                alignment: Alignment.center,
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
              child: ReelProgressBar(value: _progress, onChanged: _seek),
            ),
        ],
      ),
    );
  }

  Widget _buildActions(PostItem post) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.3,
        child: Row(
          children: [
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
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

                    _ActionIcon(
                      path: PostIcons.comment,
                      onTap: widget.onCommentTap,
                    ),

                    const SizedBox(width: 6),

                    _CountText(_formatCount(post.commentCount)),

                    const SizedBox(width: 16),

                    _ActionIcon(
                      path: _isReposted ? PostIcons.reposted : PostIcons.repost,
                      onTap: _toggleRepost,
                    ),

                    const SizedBox(width: 6),

                    _CountText(_formatCount(_repostCount)),

                    const SizedBox(width: 16),

                    _ActionIcon(path: PostIcons.share, onTap: _openShareSheet),

                    const SizedBox(width: 6),

                    _CountText(_formatCount(post.shareCount)),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 8),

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
                      child: StarAnimation(
                        key: ValueKey(_starBurst),
                        isAdding: _isFavorite,

                        // Original PostCard animation settings.
                        count: 4,
                        duration: const Duration(milliseconds: 400),
                        starSize: 12,
                        sizeVariation: 4,
                        maxDistance: 50,
                        horizontalSpread: 5,
                        horizontalSpreadStep: 3,
                        frequency: 1.2,
                        frequencyVariation: 0.6,
                        staggerDelay: 0.02,
                        animationProgress: 0.8,
                        fadeInMultiplier: 4,
                        starAsset: PostIcons.starFilled,
                        alignment: Alignment.center,

                        onComplete: () {
                          if (!mounted) return;

                          setState(() {
                            _isStarDropping = false;
                          });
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
          _buildCaption(post),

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

  // One line with "Read more", or the full text with "Read less".
  Widget _buildCaption(PostItem post) {
    const captionStyle = TextStyle(
      color: AppColors.black,
      fontSize: 14,
      height: 1.4,
    );
    const actionStyle = TextStyle(
      color: AppColors.muted,
      fontWeight: FontWeight.w600,
    );

    final caption = TextSpan(
      children: [
        TextSpan(
          text: '${post.commentUserName} ',
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        TextSpan(text: post.commentText),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Measure the text the same way the phone will draw it (font size
        // and Bold Font), to see if it fits on one line.
        var measureStyle = DefaultTextStyle.of(context).style
            .merge(captionStyle);
        if (MediaQuery.boldTextOf(context)) {
          measureStyle = measureStyle.copyWith(fontWeight: FontWeight.bold);
        }

        final painter = TextPainter(
          text: TextSpan(style: measureStyle, children: [caption]),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1,
        )..layout(maxWidth: constraints.maxWidth);
        final isLong = painter.didExceedMaxLines;
        painter.dispose();

        final Widget child;

        if (!isLong) {
          child = Text.rich(caption, style: captionStyle);
        } else if (_isCaptionExpanded) {
          child = Text.rich(
            TextSpan(
              children: [
                caption,
                TextSpan(
                  text: ' Read less',
                  style: actionStyle,
                  recognizer: _readLessTap,
                ),
              ],
            ),
            style: captionStyle,
          );
        } else {
          child = Row(
            children: [
              Flexible(
                child: Text.rich(
                  caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: captionStyle,
                ),
              ),
              GestureDetector(
                onTap: _toggleCaption,
                behavior: HitTestBehavior.opaque,
                child: Text(
                  ' Read more',
                  style: captionStyle.merge(actionStyle),
                ),
              ),
            ],
          );
        }

        return AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topLeft,
          child: SizedBox(width: double.infinity, child: child),
        );
      },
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

class ReelProgressBar extends StatefulWidget {
  const ReelProgressBar({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final double value;
  final ValueChanged<double> onChanged;

  @override
  State<ReelProgressBar> createState() => _ReelProgressBarState();
}

class _ReelProgressBarState extends State<ReelProgressBar> {
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final progress = widget.value.clamp(0.0, 1.0);
        final dotSize = _isDragging ? 14.0 : 8.0;

        void seekTo(double dx) {
          if (width <= 0) return;
          widget.onChanged((dx / width).clamp(0.0, 1.0));
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => setState(() => _isDragging = true),
          onTapUp: (details) {
            seekTo(details.localPosition.dx);
            setState(() => _isDragging = false);
          },
          onTapCancel: () => setState(() => _isDragging = false),
          onHorizontalDragStart: (details) {
            setState(() => _isDragging = true);
            seekTo(details.localPosition.dx);
          },
          onHorizontalDragUpdate: (details) {
            seekTo(details.localPosition.dx);
          },
          onHorizontalDragEnd: (_) {
            setState(() => _isDragging = false);
          },
          child: SizedBox(
            height: 20,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: SizedBox(
                width: width,
                height: 14,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      width: width,
                      height: 3,
                      color: const Color(0x66FFFFFF),
                    ),
                    Container(
                      width: width * progress,
                      height: 3,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [AppColors.primary, AppColors.primary2],
                        ),
                      ),
                    ),
                    Positioned(
                      left: (width * progress - dotSize / 2).clamp(
                        0.0,
                        width - dotSize,
                      ),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: dotSize,
                        height: dotSize,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [AppColors.primary, AppColors.primary2],
                          ),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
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
