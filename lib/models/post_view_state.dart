import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/screens/home_screen/widgets/save_colletion_sheet.dart';

/// What the user has done with a post (like, star, ...). There is one object
/// per post, shared by the home feed and the detail screen, so both always
/// show the same thing. Kept in memory only, until the API comes.
class PostViewState {
  PostViewState._(this.post)
    : isLiked = post.isLiked,
      likeCount = post.likeCount,
      isFavorite = post.isFavorite,
      isFollowing = post.isFollowing,
      repostCount = post.repostCount;

  static final _saved = <String, PostViewState>{};

  /// The same post id always gives back the same object.
  static PostViewState of(PostItem post) =>
      _saved.putIfAbsent(post.id, () => PostViewState._(post));

  final PostItem post;

  bool isLiked;
  int likeCount;
  bool isFavorite;
  bool isFollowing;
  bool isReposted = false;
  int repostCount;
  String collectionId = defaultCollectionId;
}
