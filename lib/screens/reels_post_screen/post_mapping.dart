// Turns other models into PostItem so ReelsPostScreen can show them.
// IDs are prefixed so they never collide with home post IDs.
import 'package:bluenote/models/collection_media.dart';
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/suggested_video.dart';

PostItem postFromSuggestedVideo(SuggestedVideo video) => PostItem(
  id: 'suggested-${video.id}',
  profileImage: video.authorImage,
  userName: video.authorName,
  location: '', // SuggestedVideo has no location
  timeAgo: video.timeAgo,
  postImage: video.thumbnailImage,
  likeCount: 0, // no counts in SuggestedVideo
  commentCount: 0,
  commentUserName: video.authorName,
  commentText: video.title,
  isVideo: true,
);

// Same order and length as media, so the tapped index stays correct.
List<PostItem> postsFromCollection(
  List<CollectionMedia> media, {
  required List<PostItem> posts,
  required List<SuggestedVideo> videos,
}) {
  final candidates = [...posts, ...videos.map(postFromSuggestedVideo)];
  final used = <String>{}; // page keys must be unique

  return media.map((item) {
    for (final post in candidates) {
      if (post.postImage == item.imagePath && used.add(post.id)) {
        return post;
      }
    }

    // No matching data: show the saved picture only.
    return PostItem(
      id: 'collection-${item.id}',
      profileImage: '',
      userName: '',
      location: '',
      timeAgo: '',
      postImage: item.imagePath,
      likeCount: 0,
      commentCount: 0,
      commentUserName: '',
      commentText: '',
      isVideo: item.type == CollectionMediaType.video,
    );
  }).toList();
}
