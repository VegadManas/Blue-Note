import 'package:bluenote/screens/home_screen/widgets/category_chips.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

import '../../widgets/app_bottom_navigation.dart';
import '../../widgets/app_header.dart';

import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/screens/home_screen/widgets/stories_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Static data for now. Later this can come from a controller.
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

  int _selectedCategory = 0;
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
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
            // ? Sotry feeds
            const StoriesSection(stories: _stories, visibleCount: 4),
            const Expanded(child: SizedBox.shrink()),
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
