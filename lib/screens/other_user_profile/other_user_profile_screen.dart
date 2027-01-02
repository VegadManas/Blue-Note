/*
  Profile of ANOTHER user. It reuses the Me profile widgets: ProfileHeader
  (isOwnProfile: false shows Following / Message instead of Edit Profile and
  Change Background), ProfileHighlightsRow (showNewButton: false),
  PinnedBoardsSection, ProfileTabs and ProfileMediaGrid.

  Opened from a story or a post, it shows that person's name and picture.
  Tapping a highlight opens their story. Message opens their chat.

  The menu button uses ProfileHeader's onMenuTap callback and opens
  the existing AppDrawer.
  */

import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/models/post_view_state.dart';
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/home_screen.dart' show mockStories;
import 'package:bluenote/screens/home_screen/widgets/app_drawer.dart';
import 'package:bluenote/screens/profile_screen_me/all_boards_screen.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pinned_boards_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_header.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_highlights.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_media_grid.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_tabs.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class OtherUserProfileScreen extends StatefulWidget {
  const OtherUserProfileScreen({super.key});

  @override
  State<OtherUserProfileScreen> createState() => _OtherUserProfileScreenState();
}

class _OtherUserProfileScreenState extends State<OtherUserProfileScreen> {
  // Mock details. Name and picture come from the story list.
  static const _profile = ProfileData(
    name: 'Linnea',
    userId: '9482014',
    location: 'Tokyo',
    bio: 'Visual notes, quiet matcha mornings, and 35mm film walks around Shibuya.',
    avatarImage: 'assets/images/profiles/profile_1.jpg',
    coverImage: 'assets/images/posts/background_banner.png',
    followingCount: 142,
    followersCount: 1800,
    likesCount: 6400,
    postCount: 36,
  );

  static const _highlights = [
    ProfileHighlight(
      id: '1',
      label: 'Something',
      imagePath: 'assets/images/posts/post_16.jpg',
    ),
    ProfileHighlight(
      id: '2',
      label: 'Designs',
      imagePath: 'assets/images/posts/video1.jpg',
    ),
    ProfileHighlight(
      id: '3',
      label: 'Clothes',
      imagePath: 'assets/images/posts/video2.jpg',
    ),
    ProfileHighlight(
      id: '4',
      label: 'home',
      imagePath: 'assets/images/posts/post_5.jpg',
    ),
  ];

  static const _boards = [
    PinnedBoard(
      id: '1',
      title: 'Tokyo Cafes',
      pinCount: 18,
      imagePaths: ['assets/images/posts/post_1.jpg'],
    ),
    PinnedBoard(
      id: '2',
      title: '35mm & Dusk',
      pinCount: 12,
      imagePaths: [
        'assets/images/posts/post_4.jpg',
        'assets/images/posts/post_5.jpg',
      ],
    ),
    PinnedBoard(
      id: '3',
      title: 'Night Walks',
      pinCount: 10,
      imagePaths: [
        'assets/images/posts/post_7.jpg',
        'assets/images/posts/post_13.jpg',
        'assets/images/posts/post_12.jpg',
      ],
    ),
  ];

  static const _posts = [
    ProfileMedia(id: '1', imagePath: 'assets/images/posts/post_1.jpg'),
    ProfileMedia(id: '12', imagePath: 'assets/images/posts/post_12.jpg'),
    ProfileMedia(id: '2', imagePath: 'assets/images/posts/post_2.jpg'),
    ProfileMedia(id: '3', imagePath: 'assets/images/posts/post_3.jpg'),
    ProfileMedia(id: '4', imagePath: 'assets/images/posts/post_4.jpg'),
    ProfileMedia(id: '5', imagePath: 'assets/images/posts/post_5.jpg'),
    ProfileMedia(id: '6', imagePath: 'assets/images/posts/post_6.jpg'),
    ProfileMedia(id: '7', imagePath: 'assets/images/posts/post_7.jpg'),
    ProfileMedia(id: '8', imagePath: 'assets/images/posts/post_8.jpg'),
    ProfileMedia(id: '9', imagePath: 'assets/images/posts/post_9.jpg'),
    ProfileMedia(id: '10', imagePath: 'assets/images/posts/post_10.jpg'),
  ];

  static const _videos = [
    ProfileMedia(id: '1', imagePath: 'assets/images/other_user/video_1.jpg'),
    ProfileMedia(id: '2', imagePath: 'assets/images/other_user/video_2.jpg'),
    ProfileMedia(id: '3', imagePath: 'assets/images/other_user/video_3.jpg'),
    ProfileMedia(id: '4', imagePath: 'assets/images/other_user/video_4.jpg'),
  ];

  static const _reposts = [
    ProfileMedia(id: '1', imagePath: 'assets/images/other_user/repost_1.jpg'),
    ProfileMedia(id: '2', imagePath: 'assets/images/other_user/repost_2.jpg'),
    ProfileMedia(id: '3', imagePath: 'assets/images/other_user/repost_3.jpg'),
    ProfileMedia(id: '4', imagePath: 'assets/images/other_user/repost_4.jpg'),
  ];

  bool _isFollowing = false;
  ProfileTab _selectedTab = ProfileTab.posts;

  // The person shown: same name and picture as their story or post.
  late final ProfileData _user = _readUser();

  ProfileData _readUser() {
    return ProfileData(
      name: _story.label,
      avatarImage: _story.imagePath,
      userId: _profile.userId,
      location: _profile.location,
      bio: _profile.bio,
      coverImage: _profile.coverImage,
      followingCount: _profile.followingCount,
      followersCount: _profile.followersCount,
      likesCount: _profile.likesCount,
      postCount: _profile.postCount,
    );
  }

  late final StoryItem _story = _storyFromArguments();

  // A story sends a StoryItem, a post sends {'name', 'profileImage'}.
  // Otherwise Naruto from the home list.
  StoryItem _storyFromArguments() {
    final args = Get.arguments;
    if (args is StoryItem) return args;
    if (args is Map) {
      return StoryItem(
        label: args['name'] as String,
        imagePath: args['profileImage'] as String,
        additionalImagePaths: const [],
      );
    }
    return mockStories[1];
  }

  // Remembered once, because Get.previousRoute can change after a post is
  // opened and closed.
  late final bool _cameFromStory;

  @override
  void initState() {
    super.initState();
    _cameFromStory = Get.previousRoute == AppRoutes.story;
  }

  // The Message button.
  void _openChat() {
    Get.toNamed(
      AppRoutes.chatscreen,
      arguments: {'name': _user.name, 'avatar': _user.avatarImage},
    );
  }

  // Tapping a post or video. Reposts are not opened.
  Future<void> _openMedia(ProfileMedia item) async {
    if (_selectedTab == ProfileTab.draft) return;

    // The middle tab is Videos on this screen.
    final isVideo = _selectedTab == ProfileTab.collects;
    final items = _tabItems;
    final posts = [
      for (final media in items)
        media.toPostItem(owner: _user, isVideo: isVideo),
    ];

    // The post screen starts with the same Follow / Following as here.
    final wasFollowing = _isFollowing;
    for (final post in posts) {
      PostViewState.of(post).isFollowing = wasFollowing;
    }

    await Get.toNamed(
      AppRoutes.reelspost,
      arguments: {'posts': posts, 'index': items.indexOf(item)},
    );

    if (!mounted) return;

    // Follow was changed on the post screen: show it here too.
    final changed = posts.any(
      (post) => PostViewState.of(post).isFollowing != wasFollowing,
    );
    if (changed) setState(() => _isFollowing = !wasFollowing);
  }

  // Tapping the profile picture.
  void _openUserStory() {
    // Already came from their story: just go back to it.
    if (_cameFromStory) {
      Get.back();
      return;
    }
    Get.toNamed(AppRoutes.story, arguments: _story);
  }

  // Opens this person's story with the tapped highlight.
  void _openStory(ProfileHighlight item) {
    Get.toNamed(
      AppRoutes.story,
      arguments: StoryItem(
        label: _user.name,
        // The round picture in the story header.
        imagePath: _story.imagePath,
        additionalImagePaths: [item.imagePath],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      drawer: const AppDrawer(),
      backgroundColor: AppColors.offWhite,
      body: ScrollConfiguration(
        behavior: const MaterialScrollBehavior().copyWith(
          dragDevices: PointerDeviceKind.values.toSet(),
        ),
        child: LayoutBuilder(
          builder: (_, constraints) => CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Builder(
                  builder: (context) => ProfileHeader(
                    profile: _user,
                    isOwnProfile: false,
                    onAvatarTap: _openUserStory,
                    isFollowing: _isFollowing,
                    onFollowTap: () =>
                        setState(() => _isFollowing = !_isFollowing),
                    onMessageTap: _openChat,
                    onMenuTap: () => Scaffold.of(context).openDrawer(),
                  ),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? constraints.maxWidth * 0.1 : 0,
                ),
                sliver: SliverMainAxisGroup(
                  slivers: [
                    SliverToBoxAdapter(
                      child: ProfileHighlightsRow(
                        highlights: _highlights,
                        showNewButton: false,
                        onHighlightTap: _openStory,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: PinnedBoardsSection(
                        boards: _boards,
                        onAllBoardsTap: () {
                          Get.to(
                            () => const AllBoardsScreen(isOwnProfile: false),
                            preventDuplicates: false,
                          );
                        },
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: ProfileTabs(
                        selected: _selectedTab,
                        labels: const ['Posts', 'Videos', 'Reposts'],
                        onSelected: (tab) => setState(() => _selectedTab = tab),
                      ),
                    ),
                    ProfileMediaGrid(items: _tabItems, onItemTap: _openMedia),
                    const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<ProfileMedia> get _tabItems {
    switch (_selectedTab) {
      case ProfileTab.posts:
        return _posts;
      case ProfileTab.collects:
        return _videos;
      case ProfileTab.draft:
        return _reposts;
    }
  }
}
