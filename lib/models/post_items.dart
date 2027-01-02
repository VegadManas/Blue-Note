/*
 PostItem is plain data for one feed post. The UI never cares where it came
 from, so later an API response (fromJson) can be mapped into it without
 touching the post card. id is needed once the API toggles likes.
 profileImage and postImage can be an asset path or an http(s) URL.
 Optional fields (all have defaults, so older posts keep working):
 repostCount, shareCount -> numbers next to the repost and share icons
 favoriteCount           -> number under the star on the detail screen
 hashtags                -> shown under the caption on the detail screen
 isFollowing             -> shows "Following" instead of "Follow"
 isVideo                 -> shows a play button on the image
 songTitle               -> shows a song chip on the image (null = no song)
 isReel                  -> tall reel layout with a progress bar
 A post with a song, a video or a reel also gets the mute / unmute button.
*/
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
    this.repostCount = 0,
    this.shareCount = 0,
    this.favoriteCount = 0,
    this.hashtags = const [],
    this.isLiked = false,
    this.isFavorite = false,
    this.isFollowing = false,
    this.isVideo = false,
    this.songTitle,
    this.isReel = false,
    this.images = const [],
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
  final int repostCount;
  final int shareCount;
  final int favoriteCount;
  final List<String> hashtags;
  final bool isLiked;
  final bool isFavorite;
  final bool isFollowing;
  final bool isVideo;
  final String? songTitle;
  final bool isReel; // new
  final List<String> images; // several photos in one post
}
