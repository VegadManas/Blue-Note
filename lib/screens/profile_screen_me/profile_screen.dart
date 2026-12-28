/*
 Profile screen ("Me" tab). It is ONE screen. The data decides what is shown:
 New user (profile.isNewUser, no posts): "Create Board" card, "Popular on
 BlueNote" follow suggestions and empty messages in the tabs.
 Established user: highlights, pinned boards, the posts grid, collections and
 drafts, and no suggestions.
 A list that is empty shows its empty message, a list with items shows the
 real content, so the same widgets serve both cases.
 The page is a CustomScrollView with slivers, so the grids only build the
 squares on screen.
 DEBUG SWITCH: the small round button at the bottom right flips between the
 new user and the established user while the app is running. Delete the
 floatingActionButton block (or set _showDebugSwitch to false) before release.
 All data is static mock data. Later a controller can supply the same lists
 (_highlights, _boards, _posts, _collections, _collected, _drafts) and nothing
 in the widgets changes.
*/
import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/models/suggested_creator.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/widgets/popular_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pinned_boards_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_collects.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_empty_state.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_header.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_highlights.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_media_grid.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_tabs.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _showDebugSwitch = true;

  static const _newUserProfile = ProfileData(
    name: 'Linnea',
    userId: '9482014',
    location: 'Tokyo',
    bio: 'Visual notes, quiet matcha mornings, and 35mm film walks around Shibuya.',
    avatarImage: 'assets/images/profiles/profile_1.jpg',
    followingCount: 14,
    followersCount: 5,
    likesCount: 0,
    postCount: 0,
  );

  static const _establishedProfile = ProfileData(
    name: 'Manas Vegad',
    userId: '9482014',
    location: 'Tokyo',
    bio: 'Visual notes, quiet matcha mornings, and 35mm film walks around Shibuya.',
    avatarImage: 'assets/images/posts/post_14.jpg',
    coverImage: 'assets/images/posts/background_banner.png',
    followingCount: 142,
    followersCount: 1800,
    likesCount: 6400,
    postCount: 36,
  );

  static const _suggested = [
    SuggestedCreator(
      id: '1',
      profileImage: 'assets/images/popular/creator_1.jpg',
      name: 'Kenji T.',
      subtitle: 'Film & Matcha',
      isVerified: true,
    ),
    SuggestedCreator(
      id: '2',
      profileImage: 'assets/images/popular/creator_2.jpg',
      name: 'Sara Studio',
      subtitle: 'Minimal OOTD',
      isVerified: true,
    ),
    SuggestedCreator(
      id: '3',
      profileImage: 'assets/images/popular/creator_3.jpg',
      name: 'Milo Creates',
      subtitle: 'Desk & Audio',
      hasStory: false,
    ),
  ];

  static const _mockHighlights = [
    ProfileHighlight(
      id: '1',
      label: 'Designs',
      imagePath: 'assets/images/posts/video1.jpg',
    ),
    ProfileHighlight(
      id: '2',
      label: 'Clothes',
      imagePath: 'assets/images/posts/video2.jpg',
    ),
    ProfileHighlight(
      id: '3',
      label: 'home',
      imagePath: 'assets/images/posts/post_15.jpg',
    ),
  ];

  static const _mockBoards = [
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
      id: '2',
      title: '35mm & Dusk',
      pinCount: 10,
      imagePaths: [
        'assets/images/posts/post_7.jpg',
        'assets/images/posts/post_13.jpg',
        'assets/images/posts/post_12.jpg',
      ],
    ),
  ];

  static const _mockPosts = [
    ProfileMedia(id: '1', imagePath: 'assets/images/posts/post_1.jpg'),
    ProfileMedia(id: '10', imagePath: 'assets/images/posts/post_12.jpg'),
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

  static const _mockCollections = [
    CollectionItem(
      id: '1',
      title: 'Home Decor',
      imagePath: 'assets/images/stories/story_2.png',
    ),
    CollectionItem(
      id: '2',
      title: 'Anime',
      imagePath: 'assets/images/stories/story_6.png',
    ),
    CollectionItem(
      id: '3',
      title: 'IOT',
      imagePath: 'assets/images/posts/post_1.jpg',
    ),
  ];

  static const _mockDrafts = [
    ProfileMedia(id: '2', imagePath: 'assets/images/stories/story_4.png'),
    ProfileMedia(id: '2', imagePath: 'assets/images/stories/story_5.png'),
    ProfileMedia(id: '3', imagePath: 'assets/images/stories/story_6.png'),
  ];

  bool _isEstablished = true;
  ProfileTab _selectedTab = ProfileTab.posts;

  // Edits are kept in memory only, so a restart brings back the original data.
  ProfileData _established = _establishedProfile;
  ProfileData _newUser = _newUserProfile;

  ProfileData get _profile => _isEstablished ? _established : _newUser;

  Future<void> _editProfile() async {
    final result = await Get.toNamed(
      AppRoutes.editprofile,
      arguments: _profile,
    );
    if (!mounted || result is! ProfileData) return;

    setState(() {
      if (_isEstablished) {
        _established = result;
      } else {
        _newUser = result;
      }
    });
  }

  List<ProfileHighlight> get _highlights =>
      _isEstablished ? _mockHighlights : const [];
  List<PinnedBoard> get _boards => _isEstablished ? _mockBoards : const [];
  List<ProfileMedia> get _posts => _isEstablished ? _mockPosts : const [];
  List<CollectionItem> get _collections =>
      _isEstablished ? _mockCollections : const [];
  List<ProfileMedia> get _collected => _isEstablished ? _mockPosts : const [];
  List<ProfileMedia> get _drafts => _isEstablished ? _mockDrafts : const [];

  @override
  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      floatingActionButton: _showDebugSwitch
          ? FloatingActionButton.small(
              onPressed: () => setState(() => _isEstablished = !_isEstablished),
              child: const Icon(Icons.swap_horiz),
            )
          : null,
      // Lets a mouse drag the sideways lists.
      body: ScrollConfiguration(
        behavior: const MaterialScrollBehavior().copyWith(
          dragDevices: PointerDeviceKind.values.toSet(),
        ),
        child: LayoutBuilder(
          builder: (_, constraints) => CustomScrollView(
            slivers: [
              // The banner always takes the full width.
              SliverToBoxAdapter(
                child: ProfileHeader(
                  profile: _profile,
                  onMenuTap: () => Scaffold.of(context).openDrawer(),
                  onEditProfileTap: _editProfile,
                ),
              ),
              // PC: everything below takes 80% of the width.
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: isDesktop ? constraints.maxWidth * 0.1 : 0,
                ),
                sliver: SliverMainAxisGroup(
                  slivers: [
                    SliverToBoxAdapter(
                      child: ProfileHighlightsRow(highlights: _highlights),
                    ),
                    SliverToBoxAdapter(
                      child: PinnedBoardsSection(boards: _boards),
                    ),
                    if (_profile.isNewUser)
                      const SliverToBoxAdapter(
                        child: PopularSection(creators: _suggested),
                      ),
                    SliverToBoxAdapter(
                      child: ProfileTabs(
                        selected: _selectedTab,
                        onSelected: (tab) => setState(() => _selectedTab = tab),
                      ),
                    ),
                    ..._buildTabContent(),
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

  List<Widget> _buildTabContent() {
    switch (_selectedTab) {
      case ProfileTab.posts:
        if (_posts.isEmpty) {
          return const [
            SliverToBoxAdapter(
              child: ProfileEmptyState(
                iconPath: 'assets/icons/profile_background_photo.svg',
                buttonLabel: 'Create Post',
              ),
            ),
          ];
        }
        return [ProfileMediaGrid(items: _posts)];
      case ProfileTab.collects:
        if (_collections.isEmpty && _collected.isEmpty) {
          return const [
            SliverToBoxAdapter(
              child: ProfileEmptyState(
                iconPath: 'assets/icons/profile_background_photo3.svg',
                buttonLabel: 'Explore',
              ),
            ),
          ];
        }
        return [
          SliverToBoxAdapter(
            child: ProfileCollectionsSection(collections: _collections),
          ),
          const SliverToBoxAdapter(
            child: ProfileSectionTitle(
              title: 'Photos and Video',
              actionLabel: 'Manage',
            ),
          ),
          ProfileMediaGrid(items: _collected),
        ];
      case ProfileTab.draft:
        if (_drafts.isEmpty) {
          return const [
            SliverToBoxAdapter(
              child: ProfileEmptyState(
                iconPath: 'assets/icons/profile_background_photo2.svg',
                title: 'Draft Content',
                subtitle: 'Photos and Videos are\nsaved here as Draft',
              ),
            ),
          ];
        }
        return [ProfileMediaGrid(items: _drafts, showCameraCell: true)];
    }
  }
}
