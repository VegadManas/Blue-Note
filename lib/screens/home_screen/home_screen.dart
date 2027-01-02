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
import 'package:bluenote/screens/home_screen/home_screen.dart' show mockStories;
import 'package:bluenote/widgets/category_chips.dart';
import 'package:bluenote/screens/reels_post_screen/post_mapping.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/comments_sheet.dart';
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

const mockStories = [
  StoryItem(
    label: 'Your Story',
    imagePath: 'assets/images/profiles/profile_6.jpg',
    additionalImagePaths: [
      'assets/images/stories/story_2.png',
      'assets/images/stories/story_3.png',
      'assets/images/stories/story_4.png',
    ],
    status: StoryStatus.add,
  ),
  StoryItem(label: 'Naruto', imagePath: 'assets/images/stories/story_2.png'),
  StoryItem(label: 'Mikasa', imagePath: 'assets/images/stories/story_3.png'),
  StoryItem(
    label: 'Gojo',
    imagePath: 'assets/images/stories/story_4.png',
    status: StoryStatus.live,
  ),
  StoryItem(
    label: 'Nezuko',
    imagePath: 'assets/images/stories/story_5.png',
    status: StoryStatus.follow,
  ),
  StoryItem(
    label: 'Luffy',
    imagePath: 'assets/images/stories/story_6.png',
    status: StoryStatus.follow,
  ),
];
// The Home posts, shared with the Trends screen.
const homePosts = _HomeScreenState._posts;
// The Suggested Videos, shared with the Collections screen.
const homeVideos = _HomeScreenState._videos;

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

  // Mock data. Replace with the API list later.

  static const _posts = [
    PostItem(
      id: '1',
      profileImage: 'assets/images/profiles/profile_1.jpg',
      userName: 'Linnea',
      location: 'Kyoto',
      timeAgo: '2h ago',
      postImage: 'assets/images/posts/post_10.jpg',
      likeCount: 1420,
      favoriteCount: 3840,
      hashtags: ['#ArtNotes', '#Ceramics', '#Gallery'],
      shareCount: 12,
      repostCount: 20,
      commentCount: 48,
      commentUserName: 'Linnea',
      commentText: 'Quiet matcha mornings & 3 sunlit spots to journal before the city wakes upQuiet matcha mornings & 3 sunlit spots to journal before the city wakes upQuietl matchQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha morcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & nings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsQuietl matcha mornings & 3 sunlit spotsa mornings & 3 sunlit spots to journal before the city wakes up.',
    ),
    PostItem(
      id: '2',
      profileImage: 'assets/images/profiles/profile_2.jpg',
      userName: 'Kenji',
      location: 'Shibuya',
      timeAgo: '4h ago',
      postImage: 'assets/images/posts/video1.jpg',
      likeCount: 3845,
      favoriteCount: 912,
      hashtags: ['#BlueHour', '#LiveMusic', '#BlueNote'],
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
      favoriteCount: 567,
      hashtags: ['#SlowWeekend', '#Outfit', '#Seoul'],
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
      favoriteCount: 1204,
      hashtags: ['#PourOver', '#AnalogTones', '#Tokyo'],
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
      favoriteCount: 786,
      hashtags: ['#RainyMorning', '#Coffee', '#Studio'],
      commentCount: 84,
      shareCount: 38,
      repostCount: 66,
      commentUserName: 'Milo',
      commentText: 'Rainy morning pour-over ritual & warm analog tones before studio hours .',
      songTitle: 'Midnight City-Lo-Fi Edit',
      isReel: true,
    ),
    PostItem(
      id: '6',
      profileImage:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200',
      userName: 'Emma',
      location: 'Paris',
      timeAgo: '30m ago',
      postImage: 'https://images.unsplash.com/photo-1539109136881-3be0616acf4b?w=1080&h=1350&fit=crop',
      likeCount: 2340,
      favoriteCount: 890,
      hashtags: ['#ParisStyle', '#Fashion', '#Lifestyle'],
      shareCount: 24,
      repostCount: 18,
      commentCount: 56,
      commentUserName: 'Emma',
      commentText:
          'Little moments in Paris, beautiful streets and effortless style.',
      isReel: true,
    ),

    PostItem(
      id: '7',
      profileImage:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=200',
      userName: 'Noah',
      location: 'London',
      timeAgo: '1h ago',
      postImage: 'https://images.unsplash.com/photo-1519608487953-e999c86e7455?w=1080&h=1350&fit=crop',
      likeCount: 1870,
      favoriteCount: 640,
      hashtags: ['#LondonLife', '#NightPhotography', '#CityLights'],
      shareCount: 16,
      repostCount: 12,
      commentCount: 42,
      commentUserName: 'Noah',
      commentText: 'London nights always have a different kind of magic.',
      isReel: false,
    ),

    PostItem(
      id: '8',
      profileImage:
          'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?w=200',
      userName: 'Sophia',
      location: 'Santorini',
      timeAgo: '2h ago',
      postImage: 'https://images.unsplash.com/photo-1533105079780-92b9be482077?w=1080&h=1350&fit=crop',
      likeCount: 5620,
      favoriteCount: 2100,
      hashtags: ['#Santorini', '#TravelDiary', '#Summer'],
      shareCount: 45,
      repostCount: 32,
      commentCount: 98,
      commentUserName: 'Sophia',
      commentText: 'Blue skies, white walls and endless summer memories.',
      isReel: true,
    ),

    PostItem(
      id: '9',
      profileImage:
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=200',
      userName: 'Ethan',
      location: 'New York',
      timeAgo: '3h ago',
      postImage: 'https://images.unsplash.com/photo-1518391846015-55a9cc003b25?w=1080&h=1350&fit=crop',
      likeCount: 3200,
      favoriteCount: 1200,
      hashtags: ['#NewYork', '#StreetPhotography', '#UrbanLife'],
      shareCount: 31,
      repostCount: 22,
      commentCount: 76,
      commentUserName: 'Ethan',
      commentText: 'Finding beauty in the everyday chaos of New York.',
      isReel: false,
    ),

    PostItem(
      id: '10',
      profileImage:
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=200',
      userName: 'Olivia',
      location: 'Bali',
      timeAgo: '4h ago',
      postImage: 'https://images.unsplash.com/photo-1518837695005-2083093ee35b?w=1080&h=1350&fit=crop',
      likeCount: 4890,
      favoriteCount: 1750,
      hashtags: ['#BaliLife', '#OceanViews', '#SlowLiving'],
      shareCount: 28,
      repostCount: 19,
      commentCount: 83,
      commentUserName: 'Olivia',
      commentText: 'Somewhere between the ocean and a peaceful afternoon.',
      isReel: true,
    ),

    PostItem(
      id: '11',
      profileImage:
          'https://images.unsplash.com/photo-1504593811423-6dd665756598?w=200',
      userName: 'Lucas',
      location: 'Amsterdam',
      timeAgo: '5h ago',
      postImage: 'https://images.unsplash.com/photo-1512470876302-972faa2aa9a4?w=1080&h=1350&fit=crop',
      likeCount: 2150,
      favoriteCount: 780,
      hashtags: ['#Amsterdam', '#Architecture', '#Travel'],
      shareCount: 19,
      repostCount: 14,
      commentCount: 61,
      commentUserName: 'Lucas',
      commentText:
          'Cycling through beautiful streets and discovering new corners.',
      isReel: false,
    ),

    PostItem(
      id: '12',
      profileImage:
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=200',
      userName: 'Ava',
      location: 'Florence',
      timeAgo: '6h ago',
      postImage: 'https://images.unsplash.com/photo-1516483638261-f4dbaf036963?w=1080&h=1350&fit=crop',
      likeCount: 3760,
      favoriteCount: 1450,
      hashtags: ['#Italy', '#Florence', '#ArtAndCulture'],
      shareCount: 34,
      repostCount: 26,
      commentCount: 91,
      commentUserName: 'Ava',
      commentText: 'A little Italian sunshine and a lot of beautiful memories.',
      isReel: true,
    ),

    PostItem(
      id: '13',
      profileImage:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
      userName: 'Daniel',
      location: 'Iceland',
      timeAgo: '7h ago',
      postImage: 'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?w=1080&h=1350&fit=crop',
      likeCount: 6200,
      favoriteCount: 2800,
      hashtags: ['#Iceland', '#NaturePhotography', '#Adventure'],
      shareCount: 52,
      repostCount: 41,
      commentCount: 134,
      commentUserName: 'Daniel',
      commentText: 'Nature has a way of making everything feel peaceful.',
      isReel: false,
    ),

    PostItem(
      id: '14',
      profileImage:
          'https://images.unsplash.com/photo-1534751516642-a1af1ef26a56?w=200',
      userName: 'Mia',
      location: 'Tokyo',
      timeAgo: '8h ago',
      postImage: 'https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=1080&h=1350&fit=crop',
      likeCount: 4120,
      favoriteCount: 1620,
      hashtags: ['#Tokyo', '#JapanTravel', '#CityVibes'],
      shareCount: 37,
      repostCount: 29,
      commentCount: 105,
      commentUserName: 'Mia',
      commentText: 'Tokyo streets, endless energy and unforgettable evenings.',
      isReel: true,
    ),

    PostItem(
      id: '15',
      profileImage:
          'https://images.unsplash.com/photo-1508214751196-bcfd4ca60f91?w=200',
      userName: 'James',
      location: 'Switzerland',
      timeAgo: '9h ago',
      postImage: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=1080&h=1350&fit=crop',
      likeCount: 2980,
      favoriteCount: 1100,
      hashtags: ['#Switzerland', '#Mountains', '#ExploreMore'],
      shareCount: 22,
      repostCount: 17,
      commentCount: 68,
      commentUserName: 'James',
      commentText: 'Taking the scenic route and enjoying every little moment.',
      isReel: false,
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

  // Opens the detail screen on the tapped suggested video.
  void _openSuggestedVideo(SuggestedVideo video) {
    final index = _videos.indexWhere((v) => v.id == video.id);
    if (index < 0) return;

    Get.toNamed(
      AppRoutes.reelspost,
      arguments: {
        'posts': _videos.map(postFromSuggestedVideo).toList(),
        'index': index,
      },
    );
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
      StoriesSection(
        stories: mockStories,
        visibleCount: isWide ? 6 : 4,
        onStoryTap: (story) => Get.toNamed(AppRoutes.story, arguments: story),
      ),
      for (var i = 0; i < _posts.length; i++) ...[
        // The keys keep likes and follows in place when a block is hidden.
        KeyedSubtree(
          key: ValueKey(_posts[i].id),
          child: inColumn(
            PostCard(
              post: _posts[i],
              onCommentTap: () => showCommentsSheet(context, _posts[i].id),
              onOpenPost: () async {
                await Get.toNamed(
                  AppRoutes.reelspost,
                  arguments: {'posts': _posts, 'index': i},
                );
                // Other posts may have changed while swiping, so redraw.
                if (mounted) setState(() {});
              },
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
                onVideoTap: _openSuggestedVideo,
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
