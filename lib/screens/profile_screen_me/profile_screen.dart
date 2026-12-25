/*
 Profile screen ("Me" tab). It is ONE screen. The data decides what is shown:
 profile.isNewUser (no posts yet) shows the "Popular on BlueNote" follow
 suggestions and empty messages in the tabs. When the established user view is
 added, an established profile will skip the suggestions and show posts.
 All data is static mock data. Later a controller can supply the profile and
 the suggestion list, and the widgets stay the same.
 The screen scrolls as one page and sits inside MainScreen, which owns the
 bottom bar and the drawer (the menu button opens it).
*/
import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/models/suggested_creator.dart';
import 'package:bluenote/screens/home_screen/widgets/popular_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pinned_boards_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_empty_state.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_header.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_highlights.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/profile_tabs.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const _profile = ProfileData(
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

  ProfileTab _selectedTab = ProfileTab.posts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            ProfileHeader(
              profile: _profile,
              onMenuTap: () => Scaffold.of(context).openDrawer(),
            ),
            const ProfileHighlightsRow(),
            const PinnedBoardsSection(),
            if (_profile.isNewUser) const PopularSection(creators: _suggested),
            ProfileTabs(
              selected: _selectedTab,
              onSelected: (tab) => setState(() => _selectedTab = tab),
            ),
            _buildTabContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent() {
    switch (_selectedTab) {
      case ProfileTab.posts:
        return const ProfileEmptyState(
          iconPath: 'assets/icons/profile_background_photo.svg',
          buttonLabel: 'Create Post',
        );
      case ProfileTab.collects:
        return const ProfileEmptyState(
          iconPath: 'assets/icons/profile_background_photo3.svg',
          buttonLabel: 'Explore',
        );
      case ProfileTab.draft:
        return const ProfileEmptyState(
          iconPath: 'assets/icons/profile_background_photo2.svg',
          title: 'Draft Content',
          subtitle: 'Photos and Videos are\nsaved here as Draft',
        );
    }
  }
}
