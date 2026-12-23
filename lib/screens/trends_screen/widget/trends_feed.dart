/*
 Two-column staggered feed. Posts go left, right, left, right by index. Each
 column is stacked on its own, so the columns never wait for each other.
 Card size alternates inside each column: the left column runs large, small,
 large... and the right column runs small, large, small... (the same pattern
 as the design). Size rule: large when (row + column) is even.
 Pass any number of posts. Add more items to the list and the pattern
 continues by itself.
*/
import 'package:bluenote/models/trend_post.dart';
import 'package:bluenote/screens/trends_screen/widget/trend_post_card.dart';
import 'package:material_ui/material_ui.dart';

class TrendsFeed extends StatelessWidget {
  const TrendsFeed({
    super.key,
    required this.posts,
    this.onPostTap,
    this.onLikeTap,
  });

  final List<TrendPost> posts;
  final ValueChanged<TrendPost>? onPostTap;
  final ValueChanged<TrendPost>? onLikeTap;

  static const double _gap = 10;

  @override
  Widget build(BuildContext context) {
    final left = <Widget>[];
    final right = <Widget>[];

    for (var i = 0; i < posts.length; i++) {
      final column = i % 2;
      final row = i ~/ 2;
      final isLarge = (row + column) % 2 == 0;

      final card = Padding(
        padding: const EdgeInsets.only(bottom: _gap),
        child: TrendPostCard(
          post: posts[i],
          isLarge: isLarge,
          onTap: () => onPostTap?.call(posts[i]),
          onLikeTap: () => onLikeTap?.call(posts[i]),
        ),
      );

      (column == 0 ? left : right).add(card);
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(_gap, _gap, _gap, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Column(children: left)),
          const SizedBox(width: _gap),
          Expanded(child: Column(children: right)),
        ],
      ),
    );
  }
}
