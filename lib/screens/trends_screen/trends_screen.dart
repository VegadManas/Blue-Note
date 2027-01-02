/*
 Trends screen: search bar, hashtag chips and the two-column feed. It has no
 bottom bar of its own, MainScreen provides it.
 The feed shows the same posts as the Home screen, in a random order that is
 picked once when the screen opens. Tapping a card opens ReelsPostScreen on
 that post. Likes are shared with Home and ReelsPostScreen (PostViewState).
*/
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/post_view_state.dart';
import 'package:bluenote/models/trend_post.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/home_screen.dart' show homePosts;
import 'package:bluenote/screens/trends_screen/widget/trends_feed.dart';
import 'package:bluenote/screens/trends_screen/widget/trends_search_bar.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/category_chips.dart';
import 'package:get/get.dart';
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

  // Shuffled once. A rebuild never changes the order.
  // It is a copy, so the Home list keeps its own order.
  late final List<PostItem> _posts = List.of(homePosts)..shuffle();

  int _selectedChip = 0;

  // The card's view of a post, with the latest like values.
  TrendPost _toTrend(PostItem post) {
    final view = PostViewState.of(post);

    return TrendPost(
      id: post.id,
      imagePath: post.postImage,
      title: post.commentText,
      authorName: post.userName,
      authorImage: post.profileImage,
      likeCount: view.likeCount,
      isLiked: view.isLiked,
    );
  }

  Future<void> _openPost(TrendPost trend) async {
    final index = _posts.indexWhere((post) => post.id == trend.id);
    if (index < 0) return;

    await Get.toNamed(
      AppRoutes.reelspost,
      arguments: {'posts': _posts, 'index': index},
    );
    // Likes may have changed there, so redraw.
    if (mounted) setState(() {});
  }

  void _toggleLike(TrendPost trend) {
    final post = _posts.firstWhere((post) => post.id == trend.id);
    final view = PostViewState.of(post);

    setState(() {
      view.isLiked = !view.isLiked;
      view.likeCount += view.isLiked ? 1 : -1;
    });
  }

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
                Expanded(
                  child: TrendsFeed(
                    posts: _posts.map(_toTrend).toList(),
                    onPostTap: _openPost,
                    onLikeTap: _toggleLike,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
