/*
 Trends screen: search bar, hashtag chips and the two-column feed. It has no
 bottom bar of its own, MainScreen provides it. All data is static mock data.
 Later the posts and chips can come from a controller and nothing else
 changes.
*/
import 'package:bluenote/models/trend_post.dart';
import 'package:bluenote/screens/trends_screen/widget/trends_feed.dart';
import 'package:bluenote/screens/trends_screen/widget/trends_search_bar.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/category_chips.dart';
import 'package:material_ui/material_ui.dart';

class TrendsScreen extends StatefulWidget {
  const TrendsScreen({super.key});

  @override
  State<TrendsScreen> createState() => _TrendsScreenState();
}

class _TrendsScreenState extends State<TrendsScreen> {
  static const _chips = [
    'All Trends',
    '#BlueHour',
    '#MinimalDesk',
    '#Matcha',
    '#35mmFilm',
    '#OOTD',
  ];

  static const _posts = [
    TrendPost(
      id: '1',
      imagePath: 'assets/images/posts/post_1.jpg',
      title: 'Quiet matcha mornings & 3 sunlit spots to journal',
      authorName: 'Linnea',
      authorImage: 'assets/images/profiles/profile_1.jpg',
      likeCount: 1400,
      isLiked: true,
    ),
    TrendPost(
      id: '2',
      imagePath: 'assets/images/posts/post_2.jpg',
      title: '35mm balcony light & Sunday espresso notes',
      authorName: 'Kenji',
      authorImage: 'assets/images/profiles/profile_2.jpg',
      likeCount: 894,
    ),
    TrendPost(
      id: '3',
      imagePath: 'assets/images/posts/post_3.jpg',
      title: 'Compact desk reset for deep creative focus',
      authorName: 'Milo',
      authorImage: 'assets/images/popular/creator_3.jpg',
      likeCount: 642,
    ),
    TrendPost(
      id: '4',
      imagePath: 'assets/images/posts/post_4.jpg',
      title: 'Blue hour walks after rain: neon & sky tones',
      authorName: 'Kenji',
      authorImage: 'assets/images/profiles/profile_2.jpg',
      likeCount: 3200,
      isLiked: true,
    ),
    TrendPost(
      id: '5',
      imagePath: 'assets/images/posts/post_5.jpg',
      title: 'Soft knits, denim and a canvas tote for slow weekends',
      authorName: 'Sara',
      authorImage: 'assets/images/profiles/profile_3.jpg',
      likeCount: 1688,
    ),
    TrendPost(
      id: '6',
      imagePath: 'assets/images/posts/post_5.jpg',
      title: 'A minimal skincare shelf in morning light',
      authorName: 'Sara',
      authorImage: 'assets/images/profiles/profile_3.jpg',
      likeCount: 512,
    ),
  ];

  int _selectedChip = 0;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 600;
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: FractionallySizedBox(
            widthFactor: isWide ? 0.4 : 1,
            child: Column(
              children: [
                const TrendsSearchBar(),
                CategoryChips(
                  categories: _chips,
                  selectedIndex: _selectedChip,
                  onSelected: (index) => setState(() => _selectedChip = index),
                ),
                const Divider(height: 5, color: AppColors.border),
                const Expanded(child: TrendsFeed(posts: _posts)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
