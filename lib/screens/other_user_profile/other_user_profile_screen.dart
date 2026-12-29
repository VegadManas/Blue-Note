/*
 Profile of ANOTHER user. It reuses the Me profile widgets: ProfileHeader
 (isOwnProfile: false shows Following / Message instead of Edit Profile and
 Change Background), ProfileHighlightsRow (showNewButton: false),
 PinnedBoardsSection, ProfileTabs and ProfileMediaGrid.

 The menu button is added separately on top of ProfileHeader and opens
 the existing AppDrawer. ProfileHeader itself is not modified.
*/

import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/screens/home_screen/widgets/app_drawer.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pinned_boards_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_header.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_highlights.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_media_grid.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_tabs.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class OtherUserProfileScreen extends StatefulWidget {
  const OtherUserProfileScreen({super.key});

  @override
  State<OtherUserProfileScreen> createState() => _OtherUserProfileScreenState();
}

class _OtherUserProfileScreenState extends State<OtherUserProfileScreen> {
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

  bool _isFollowing = true;
  ProfileTab _selectedTab = ProfileTab.posts;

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
                child: Stack(
                  children: [
                    ProfileHeader(
                      profile: _profile,
                      isOwnProfile: false,
                      isFollowing: _isFollowing,
                      onFollowTap: () =>
                          setState(() => _isFollowing = !_isFollowing),
                    ),

                    Positioned(
                      top: 10,
                      left: 10,
                      child: Builder(
                        builder: (context) => IconButton(
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                          icon: const Icon(Icons.menu, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? constraints.maxWidth * 0.1 : 0,
                ),
                sliver: SliverMainAxisGroup(
                  slivers: [
                    const SliverToBoxAdapter(
                      child: ProfileHighlightsRow(
                        highlights: _highlights,
                        showNewButton: false,
                      ),
                    ),

                    const SliverToBoxAdapter(
                      child: PinnedBoardsSection(boards: _boards),
                    ),

                    SliverToBoxAdapter(
                      child: ProfileTabs(
                        selected: _selectedTab,
                        labels: const ['Posts', 'Videos', 'Reposts'],
                        onSelected: (tab) => setState(() => _selectedTab = tab),
                      ),
                    ),

                    ProfileMediaGrid(items: _tabItems),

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
