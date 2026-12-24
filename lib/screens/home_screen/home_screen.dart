/*
 Home screen: pinned header and category chips, then one scrolling list with
 the stories row first, then the posts, and the "Popular on BlueNote" block.
 All data here is static mock data.

 Layout by width:
   under 600   mobile layout: full width, Popular between posts
   600 to 899  centred feed column, Popular between posts
   900 and up  centred feed column, Popular in a right-hand side panel
 To move the Popular block in the feed, change _popularAfterPost.
*/
import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/models/suggested_creator.dart';
import 'package:bluenote/widgets/category_chips.dart';
import 'package:bluenote/screens/home_screen/widgets/popular_section.dart';
import 'package:bluenote/screens/home_screen/widgets/post_card.dart';
import 'package:bluenote/screens/home_screen/widgets/stories_section.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/screens/home_screen/widgets/app_header.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _popularAfterPost = 2;

  static const double _mobileBreakpoint = 600;
  static const double _sidePanelBreakpoint = 900;
  static const double _feedWidth = 520;
  static const double _sidePanelWidth = 320;
  static const double _panelGap = 24;

  static const _categories = [
    'For You',
    'Fashion',
    'Travel',
    'Food',
    'Tech',
    'Beauty',
    'Music',
  ];

  static const _stories = [
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_1.png',
      status: StoryStatus.add,
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_2.png',
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_1.png',
      status: StoryStatus.add,
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_2.png',
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_1.png',
      status: StoryStatus.add,
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_2.png',
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_1.png',
      status: StoryStatus.add,
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_2.png',
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_3.png',
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_4.png',
      status: StoryStatus.live,
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_5.png',
      status: StoryStatus.follow,
    ),
    StoryItem(
      label: 'Your Story',
      imagePath: 'assets/images/stories/story_6.png',
      status: StoryStatus.follow,
    ),
  ];

  static const _posts = [
    PostItem(
      id: '1',
      profileImage: 'assets/images/profiles/profile_1.jpg',
      userName: 'Linnea',
      location: 'Kyoto',
      timeAgo: '2h ago',
      postImage: 'assets/images/posts/post_1.jpg',
      likeCount: 1420,
      commentCount: 48,
      commentUserName: 'Linnea',
      commentText: 'Quiet matcha mornings & 3 sunlit spots to journal before the city wakes up.',
    ),
    PostItem(
      id: '2',
      profileImage: 'assets/images/profiles/profile_2.jpg',
      userName: 'Kenji',
      location: 'Shibuya',
      timeAgo: '4h ago',
      postImage: 'assets/images/posts/post_2.jpg',
      likeCount: 3845,
      commentCount: 112,
      commentUserName: 'Kenji',
      commentText: 'Blue hour walks after rain: neon & sky-blue reflections along the side streets.',
    ),
    PostItem(
      id: '3',
      profileImage: 'assets/images/profiles/profile_3.jpg',
      userName: 'Sara',
      location: 'Seoul',
      timeAgo: '6h ago',
      postImage: 'assets/images/posts/post_3.jpg',
      likeCount: 1688,
      commentCount: 32,
      commentUserName: 'Sara',
      commentText:
          'Soft knits, denim and a canvas tote for slow weekend mornings.',
    ),
  ];

  static const _creators = [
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

  int _selectedCategory = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        // Lets a mouse drag the sideways lists (stories, creators, chips).
        child: ScrollConfiguration(
          behavior: const MaterialScrollBehavior().copyWith(
            dragDevices: PointerDeviceKind.values.toSet(),
          ),
          child: Column(
            children: [
              // This context is above HomeScreen's Scaffold, so it finds+
              // MainScreen's Scaffold, which holds the drawer.
              AppHeader(onMenuTap: () => Scaffold.of(context).openDrawer()),
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: _mobileBreakpoint,
                  ),
                  child: CategoryChips(
                    categories: _categories,
                    selectedIndex: _selectedCategory,
                    onSelected: (index) =>
                        setState(() => _selectedCategory = index),
                  ),
                ),
              ),
              const Divider(height: 1, color: AppColors.border),
              Expanded(child: LayoutBuilder(builder: _buildBody)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, BoxConstraints constraints) {
    final width = constraints.maxWidth;
    final isWide = width >= _mobileBreakpoint;
    final hasSidePanel = width >= _sidePanelBreakpoint;

    final feedWidth = isWide ? _feedWidth : width;
    final contentWidth = hasSidePanel
        ? _feedWidth + _panelGap + _sidePanelWidth
        : feedWidth;
    final left = (width - contentWidth) / 2;

    // The list spans the whole window, so the mouse wheel works anywhere.
    // Padding keeps the posts in their column.
    final feed = ListView.builder(
      padding: EdgeInsets.only(left: left, right: width - left - feedWidth),
      itemCount: _posts.length + (hasSidePanel ? 1 : 2),
      itemBuilder: (context, index) {
        if (index == 0) {
          return StoriesSection(
            stories: _stories,
            visibleCount: isWide ? 6 : 4,
          );
        }
        var postIndex = index - 1;
        if (!hasSidePanel) {
          final popularIndex =
              _popularAfterPost.clamp(0, _posts.length).toInt() + 1;
          if (index == popularIndex) {
            return const PopularSection(creators: _creators);
          }
          if (index > popularIndex) postIndex--;
        }
        final post = _posts[postIndex];
        final card = PostCard(key: ValueKey(post.id), post: post);
        if (!isWide) return card;

        return Center(child: SizedBox(width: 400, child: card));
      },
    );

    return Stack(
      children: [
        Positioned.fill(child: feed),
        if (hasSidePanel)
          Positioned(
            top: 16,
            left: left + _feedWidth + _panelGap,
            width: _sidePanelWidth,
            child: const PopularSection(creators: _creators),
          ),
      ],
    );
  }
}
