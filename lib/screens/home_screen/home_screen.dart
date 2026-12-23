/*
 Home screen: pinned header and category chips, then one scrolling list with
 the stories row first, then the posts, and the "Popular on BlueNote" block
 placed between two posts. All data here is static mock data. Later the lists
 can come from a controller and nothing else changes.
 To move the Popular block, change _popularAfterPost (it appears after that
 many posts).
*/
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/models/suggested_creator.dart';
import 'package:bluenote/screens/home_screen/widgets/category_chips.dart';
import 'package:bluenote/screens/home_screen/widgets/popular_section.dart';
import 'package:bluenote/screens/home_screen/widgets/post_card.dart';
import 'package:bluenote/screens/home_screen/widgets/stories_section.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_bottom_navigation.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _popularAfterPost = 2;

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
      profileImage: 'assets/images/posts/profile_1.jpg',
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
      profileImage: 'assets/images/posts/profile_2.jpg',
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
      profileImage: 'assets/images/posts/profile_3.jpg',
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
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final popularIndex =
        (_popularAfterPost < _posts.length
            ? _popularAfterPost
            : _posts.length) +
        1;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const AppHeader(),
            CategoryChips(
              categories: _categories,
              selectedIndex: _selectedCategory,
              onSelected: (index) => setState(() => _selectedCategory = index),
            ),
            const Divider(height: 1, color: AppColors.border),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: _posts.length + 2,
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return const StoriesSection(stories: _stories);
                  }
                  if (index == popularIndex) {
                    return const PopularSection(creators: _creators);
                  }
                  final postIndex = index - 1 - (index > popularIndex ? 1 : 0);
                  return PostCard(post: _posts[postIndex]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
      ),
    );
  }
}
