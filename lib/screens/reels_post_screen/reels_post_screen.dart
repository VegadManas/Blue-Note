/*
 Detail screen for one post or reel (photos only for now).
 It opens on the tapped post. Swipe up or down for the next or previous one.
 Get.arguments: {'posts': List<PostItem>, 'index': int}
 Optional: 'openComments': true opens the comments of that post right away.
*/

import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/widgets/post_card.dart';
import 'package:bluenote/screens/home_screen/widgets/post_option.dart';
import 'package:bluenote/screens/home_screen/widgets/save_colletion_sheet.dart';
import 'package:bluenote/models/post_view_state.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/comments_sheet.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/pulse_reels_header.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/reels_post_actions.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/reels_post_bottom_section.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/reels_post_caption.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/reels_post_content.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/reels_post_header.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/reels_post_profile.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/share_sheet.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ReelsPostScreen extends StatefulWidget {
  const ReelsPostScreen({super.key});

  @override
  State<ReelsPostScreen> createState() => _ReelsPostScreenState();
}

class _ReelsPostScreenState extends State<ReelsPostScreen> {
  late final List<PostItem> _posts;
  late final PageController _pages;
  late int _index;

  // Set only when opened as a Pulse feed.
  String? _pulseNames;
  List<String> _pulseAvatars = const [];

  // Mute state for the current post.
  bool _isMuted = true;

  @override
  void initState() {
    super.initState();

    final args = Get.arguments as Map;
    _posts = args['posts'] as List<PostItem>;
    _index = args['index'] as int;
    _pulseNames = args['pulseNames'] as String?;
    _pulseAvatars = args['pulseAvatars'] as List<String>? ?? const [];

    _pages = PageController(initialPage: _index);

    if (args['openComments'] == true) {
      final postId = _posts[_index].id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) showCommentsSheet(context, postId);
      });
    }
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  bool _isReel(PostItem post) => post.isReel || post.isVideo;

  void _toggleMute() {
    setState(() {
      _isMuted = !_isMuted;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentPost = _posts[_index];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  controller: _pages,
                  scrollDirection: Axis.vertical,
                  itemCount: _posts.length,
                  onPageChanged: (index) {
                    setState(() {
                      _index = index;
                      _isMuted = true;
                    });
                  },
                  itemBuilder: (_, index) => _PostPage(
                    key: ValueKey(_posts[index].id),
                    post: _posts[index],
                    showTime: _pulseNames != null,
                  ),
                ),

                // Header stays still while posts scroll.
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: _pulseNames != null
                      ? PulseReelsHeader(
                          names: _pulseNames!,
                          avatars: _pulseAvatars,
                          onMoreTap: showPostOptionsSheet,
                        )
                      : ReelsPostHeader(
                          color: _isReel(currentPost)
                              ? AppColors.white
                              : AppColors.black,
                          onMoreTap: showPostOptionsSheet,
                          isMuted: _isMuted,
                          onMuteTap: _toggleMute,
                          showMuteButton:
                              currentPost.isReel ||
                              currentPost.isVideo ||
                              currentPost.songTitle != null,
                        ),
                ),
              ],
            ),
          ),

          ReelsPostBottomSection(
            layout: _pulseNames == null
                ? ReelsPostBottomLayout.first
                : ReelsPostBottomLayout.shareToChat,
            avatar: _pulseNames == null ? null : _pulseAvatars.first,
            onShare: () => showShareSheet(context, currentPost.postImage),
            // Tap "Say something...": comments open with the keyboard.
            onTap: () =>
                showCommentsSheet(context, currentPost.id, openKeyboard: true),
          ),
        ],
      ),
    );
  }
}

// One post. It has its own animation counters.
class _PostPage extends StatefulWidget {
  const _PostPage({super.key, required this.post, this.showTime = false});

  final PostItem post;
  final bool showTime; // elapsed and total time by the progress bar

  @override
  State<_PostPage> createState() => _PostPageState();
}

class _PostPageState extends State<_PostPage> {
  late final PostViewState _view = PostViewState.of(widget.post);

  // Animation counters.
  int _heartBurst = 0;
  int _starBurst = 0;
  bool _isStarDropping = false;

  // Progress bar position, from 0 (start) to 1 (end).
  double _progress = 0;

  // Reels and videos use the full screen layout.
  bool get _isReel => _view.post.isReel || _view.post.isVideo;

  void _toggleLike() {
    setState(() {
      _view.isLiked = !_view.isLiked;
      _view.likeCount += _view.isLiked ? 1 : -1;
      _heartBurst++;
    });
  }

  // Double tap only adds a like.
  void _likeByDoubleTap() {
    setState(() {
      _heartBurst++;

      if (!_view.isLiked) {
        _view.isLiked = true;
        _view.likeCount++;
      }
    });
  }

  Future<void> _openSaveSheet() async {
    final wasSaved = _view.isFavorite;
    final oldId = _view.collectionId;
    String? picked;

    await showSaveCollectionSheet(
      postImage: _view.post.postImage,
      selectedId: oldId,
      isRemoving: wasSaved,
      onSelected: (id) => picked = id,
    );

    // Closed without choosing: nothing changes.
    if (picked == null) return;

    final removing = wasSaved && picked == oldId;
    _view.collectionId = removing ? defaultCollectionId : picked!;

    // Moved to another collection: the star stays filled.
    if (wasSaved && !removing) return;

    await Future<void>.delayed(const Duration(milliseconds: 200));

    if (!mounted) return;

    setState(() {
      _view.isFavorite = !wasSaved;
      _isStarDropping = _view.isFavorite;
      _starBurst++;
    });
  }

  void _toggleRepost() {
    setState(() {
      _view.isReposted = !_view.isReposted;
      _view.repostCount += _view.isReposted ? 1 : -1;
    });
  }

  void _openProfile() {
    // Opened from a profile grid: that profile is the screen behind this one.
    if (_view.post.id.startsWith(ProfileMedia.postIdPrefix)) {
      Get.back();
      return;
    }

    Get.toNamed(
      AppRoutes.otherProfileScreen,
      arguments: {
        'name': _view.post.userName,
        'profileImage': _view.post.profileImage,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        ReelsPostContent(
          image: _view.post.postImage,
          images: _view.post.images,
          isReel: _isReel,
          isLiked: _view.isLiked,
          heartBurst: _heartBurst,
          onDoubleTap: _likeByDoubleTap,
          hasPlayButton: _view.post.isReel,
        ),

        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 0, 8, _isReel ? 4 : 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(child: _buildInfo()),
                      const SizedBox(width: 8),

                      ReelsPostActions(
                        view: _view,
                        starBurst: _starBurst,
                        isStarDropping: _isStarDropping,
                        onLike: _toggleLike,
                        onFavorite: _openSaveSheet,
                        onComment: () =>
                            showCommentsSheet(context, _view.post.id),
                        onRepost: _toggleRepost,
                        onShare: () =>
                            showShareSheet(context, _view.post.postImage),
                        onStarAnimationEnd: () {
                          if (!mounted) return;

                          setState(() {
                            _isStarDropping = false;
                          });
                        },
                      ),
                    ],
                  ),
                ),

                // Gradient bar at the end, only for reels and videos.
                if (_isReel)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: ReelProgressBar(
                            value: _progress,
                            onChanged: (value) {
                              setState(() {
                                _progress = value;
                              });
                            },
                          ),
                        ),
                        if (widget.showTime) ...[
                          const SizedBox(width: 8),
                          // Dummy 45 second length.
                          Text(
                            '00:${(_progress * 45).round().toString().padLeft(2, '0')} / 00:45',
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Bottom left: profile, caption and extra information.
  Widget _buildInfo() {
    final post = _view.post;

    // Saved pictures without post data have nothing to show here.
    if (post.userName.isEmpty) return const SizedBox.shrink();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReelsPostProfile(
          image: post.profileImage,
          name: post.userName,
          isFollowing: _view.isFollowing,
          onProfileTap: _openProfile,
          onFollowTap: () {
            setState(() {
              _view.isFollowing = !_view.isFollowing;
            });
          },
        ),

        const SizedBox(height: 10),

        ReelsPostCaption(text: post.commentText, hashtags: post.hashtags),

        const SizedBox(height: 8),

        _buildChips(),
      ],
    );
  }

  // Location and song side by side. Without a song, only the location.
  Widget _buildChips() {
    final post = _view.post;

    if (post.location.isEmpty && post.songTitle == null) {
      return const SizedBox.shrink();
    }

    final location = _InfoChip(
      iconPath: 'assets/icons/reels_location.svg',
      text: post.location,
    );

    if (post.songTitle == null) return location;

    return LayoutBuilder(
      builder: (context, constraints) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // A long place name may use less than half, so the song has room.
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.45),
            child: location,
          ),

          const SizedBox(width: 6),

          Flexible(
            child: _InfoChip(
              iconPath: 'assets/icons/reels_music.svg',
              text: post.songTitle!,
            ),
          ),
        ],
      ),
    );
  }
}

// Small dark pill with an icon (location, song name).
class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.iconPath, required this.text});

  final String iconPath;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(iconPath, width: 14, height: 14),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
