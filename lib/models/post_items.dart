class PostItem {
  const PostItem({
    required this.id,
    required this.profileImage,
    required this.userName,
    required this.location,
    required this.timeAgo,
    required this.postImage,
    required this.likeCount,
    required this.commentCount,
    required this.commentUserName,
    required this.commentText,
    this.isLiked = false,
    this.isFavorite = false,
  });

  final String id;
  final String profileImage;
  final String userName;
  final String location;
  final String timeAgo;
  final String postImage;
  final int likeCount;
  final int commentCount;
  final String commentUserName;
  final String commentText;
  final bool isLiked;
  final bool isFavorite;
}
