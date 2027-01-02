/*
 NotificationItem is plain data for one notification. type decides which tile
 is drawn. Only the fields a type needs are filled in, the rest stay null:
 followRequest / follow -> userName, avatarImage, timeAgo, detail
 comment   -> userName, avatarImage, timeAgo, thumbnailImage, commentText
 mention   -> userName, timeAgo, thumbnailImage, mentionHandle, mentionText
 repost    -> userName, timeAgo, thumbnailImage, postTitle
 likesSaves-> userName, timeAgo, thumbnailImage, postTitle, otherCount,
              likerAvatars
 comment / mention / repost also use postId (PostItem.id) to open the post.
 Later an API response can be mapped into this class.
*/
enum NotificationType {
  followRequest,
  follow,
  comment,
  mention,
  repost,
  likesSaves,
}

class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.type,
    required this.userName,
    required this.timeAgo,
    this.postId,
    this.avatarImage,
    this.thumbnailImage,
    this.detail,
    this.commentText,
    this.mentionHandle,
    this.mentionText,
    this.postTitle,
    this.otherCount = 0,
    this.likerAvatars = const [],
  });

  final String id;
  final NotificationType type;
  final String userName;
  final String timeAgo;
  final String? postId;
  final String? avatarImage;
  final String? thumbnailImage;
  final String? detail;
  final String? commentText;
  final String? mentionHandle;
  final String? mentionText;
  final String? postTitle;
  final int otherCount;
  final List<String> likerAvatars;
}
