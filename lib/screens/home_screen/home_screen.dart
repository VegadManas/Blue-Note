/*
 Home screen: pinned header and category chips, then one scrolling list with
 the stories row first, then the posts, with the "Popular on BlueNote" and
 "Suggested Videos" blocks between them.
 All data here is static mock data.

 Layout by width:
   under 600   mobile layout: full width, Popular between posts
   600 to 899  centred feed column, Popular between posts
   900 and up  centred feed column, Popular in a right-hand side panel
 To move a block in the feed, change _popularAfterPost or
 _suggestedAfterPost.
 "Hide all" removes a block. Pull down to refresh (or restart) to get it back.
*/
import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/models/suggested_creator.dart';
import 'package:bluenote/models/suggested_video.dart';
import 'package:bluenote/screens/home_screen/widgets/app_drawer.dart';
import 'package:bluenote/widgets/category_chips.dart';
import 'package:bluenote/screens/home_screen/widgets/popular_section.dart';
import 'package:bluenote/screens/home_screen/widgets/post_card.dart';
import 'package:bluenote/screens/home_screen/widgets/stories_section.dart';
import 'package:bluenote/screens/home_screen/widgets/suggest_video_section.dart';
import 'package:bluenote/theme/app_colors.dart';

import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bluenote/widgets/app_header.dart';

import '../../routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _popularAfterPost = 2;
  static const _suggestedAfterPost = 3;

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
      postImage: 'assets/images/posts/post_10.jpg',
      likeCount: 1420,
      shareCount: 12,
      repostCount: 20,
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
      postImage: 'assets/images/posts/video1.jpg',
      likeCount: 3845,
      shareCount: 12,
      repostCount: 20,
      commentCount: 112,
      commentUserName: 'Kenji',
      commentText: 'Blue hour walks after rain: neon & sky-blue reflections along the side streets.',
      isVideo: true,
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
      shareCount: 12,
      repostCount: 20,
      commentUserName: 'Sara',
      commentText:
          'Soft knits, denim and a canvas tote for slow weekend mornings.',
    ),
    PostItem(
      id: '4',
      profileImage: 'assets/images/profiles/profile_4.png',
      userName: 'Milo',
      location: 'Tokyo',
      timeAgo: '1h ago',
      postImage: 'assets/images/posts/post_12.jpg',
      likeCount: 4920,
      commentCount: 84,
      shareCount: 38,
      repostCount: 66,
      commentUserName: 'Milo',
      commentText: 'Rainy morning pour-over ritual & warm analog tones before studio hours .',
      songTitle: 'Midnight City-Lo-Fi Edit',
      isReel: true,
    ),
    PostItem(
      id: '5',
      profileImage: 'assets/images/profiles/defult_profile_1.png',
      userName: 'Manas',
      location: 'Tokyo',
      timeAgo: '3h ago',
      postImage: 'assets/images/posts/video6.jpg',
      likeCount: 4920,
      commentCount: 84,
      shareCount: 38,
      repostCount: 66,
      commentUserName: 'Milo',
      commentText: 'Rainy morning pour-over ritual & warm analog tones before studio hours .',
      songTitle: 'Midnight City-Lo-Fi Edit',
      isReel: true,
    ),
  ];

  // ??  populor creators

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

  // ?  suggested videos in home  screen
  // Thumbnails reuse the post pictures until the video pictures are added.
  static const _videos = [
    SuggestedVideo(
      id: '1',
      thumbnailImage: 'assets/images/posts/video2.jpg',
      authorName: 'kenji',
      authorImage: 'assets/images/profiles/profile_2.jpg',
      title: 'Late night synth & stage lights',
      timeAgo: '1h ago',
    ),
    SuggestedVideo(
      id: '2',
      thumbnailImage: 'assets/images/posts/video3.jpg',
      authorName: 'linnea',
      authorImage: 'assets/images/profiles/profile_1.jpg',
      title: 'Pour-over mornings in Daikanyama',
      timeAgo: '3h ago',
    ),
    SuggestedVideo(
      id: '3',
      thumbnailImage: 'assets/images/posts/video4.jpg',
      authorName: 'sara',
      authorImage: 'assets/images/profiles/profile_3.jpg',
      title: 'Quiet Sunday gallery walk',
      timeAgo: '5h ago',
    ),
    SuggestedVideo(
      id: '4',
      thumbnailImage: 'assets/images/posts/video5.jpg',
      authorName: 'milo',
      authorImage: 'assets/images/profiles/profile_4.png',
      title: '35mm roll test at golden hour',
      timeAgo: '8h ago',
    ),
  ];

  int _selectedCategory = 0;

  // Kept only in memory, so hidden blocks come back on refresh or restart.
  bool _showPopular = true;
  bool _showSuggested = true;

  Future<void> _refresh() async {
    setState(() {
      _showPopular = true;
      _showSuggested = true;
    });
  }

  Widget _buildPopular() => PopularSection(
    key: const ValueKey('popular'),
    creators: _creators,

    onProfileTap: (creator) {
      Get.toNamed(
        AppRoutes.otherProfileScreen,
        arguments: {'name': creator.name, 'avatar': creator.profileImage},
      );
    },

    onHideAll: () => setState(() => _showPopular = false),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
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
              AppHeader(
                title: 'BlueNote',

                leading: Builder(
                  builder: (context) => IconButton(
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/header_icon/menu.svg',
                      width: 14,
                      height: 14,
                    ),
                  ),
                ),

                actions: [
                  IconButton(
                    onPressed: () {
                      Get.toNamed(AppRoutes.notification);
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/header_icon/notification.svg',
                      width: 24,
                      height: 24,
                    ),
                  ),
                ],
              ),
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

    // On wide screens posts and videos share one narrower column.
    Widget inColumn(Widget child) =>
        isWide ? Center(child: SizedBox(width: 400, child: child)) : child;

    final items = <Widget>[
      StoriesSection(stories: _stories, visibleCount: isWide ? 6 : 4),
      for (var i = 0; i < _posts.length; i++) ...[
        // The keys keep likes and follows in place when a block is hidden.
        KeyedSubtree(
          key: ValueKey(_posts[i].id),
          child: inColumn(
            PostCard(
              post: _posts[i],
              onProfileTap: () {
                Get.toNamed(
                  AppRoutes.otherProfileScreen,
                  arguments: {
                    'name': _posts[i].userName,
                    'profileImage': _posts[i].profileImage,
                  },
                );
              },
            ),
          ),
        ),
        if (_showPopular && !hasSidePanel && i + 1 == _popularAfterPost)
          _buildPopular(),
        if (_showSuggested && i + 1 == _suggestedAfterPost)
          KeyedSubtree(
            key: const ValueKey('suggested'),
            child: inColumn(
              SuggestedVideosSection(
                videos: _videos,
                onHideAll: () => setState(() => _showSuggested = false),
              ),
            ),
          ),
      ],
    ];

    // The list spans the whole window, so the mouse wheel works anywhere.
    // Padding keeps the posts in their column.
    final feed = ListView.builder(
      padding: EdgeInsets.only(left: left, right: width - left - feedWidth),
      itemCount: items.length,
      itemBuilder: (context, index) => items[index],
      findChildIndexCallback: (key) {
        final index = items.indexWhere((item) => item.key == key);
        return index < 0 ? null : index;
      },
      // Allows pull to refresh even when the feed is short.
      physics: const AlwaysScrollableScrollPhysics(),
    );

    return Stack(
      children: [
        Positioned.fill(
          child: RefreshIndicator(onRefresh: _refresh, child: feed),
        ),
        if (hasSidePanel && _showPopular)
          Positioned(
            top: 16,
            left: left + _feedWidth + _panelGap,
            width: _sidePanelWidth,
            child: _buildPopular(),
          ),
      ],
    );
  }
}
