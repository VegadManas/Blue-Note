/// One comment under a post.
class PostComment {
  PostComment({
    required this.userName,
    required this.avatar,
    this.text,
    this.image,
    this.likeCount = 0,
    this.isLiked = false,
    this.canTranslate = false,
  });

  final String userName;
  final String avatar;
  final String? text; // null = picture only
  final String? image; // sticker or picture, null = text only
  final int likeCount; // likes from other people
  bool isLiked; // did I like it?
  final bool canTranslate; // shows "See translation"
}
