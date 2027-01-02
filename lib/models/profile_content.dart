/*
  Plain data classes for the lists on the Profile screen. Each one is only the
  fields the UI needs, so later an API response (fromJson) can be mapped into
  them. All image values can be an asset path or an http URL.
  ProfileHighlight -> round bubble under the header (label and picture)
  PinnedBoard      -> a board card: title, number of pins, up to two pictures
                      (the first is shown big, the second small beside it)
  CollectionItem   -> a small grey card in Collects (picture and name)
  ProfileMedia     -> one square picture in a grid (posts, collected photos
                      and videos, drafts)
  ProfileMedia.toPostItem turns a grid square into a PostItem, so it can be
  opened in ReelsPostScreen.
  */
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/models/profile_data.dart';

class ProfileHighlight {
  const ProfileHighlight({
    required this.id,
    required this.label,
    required this.imagePath,
  });

  final String id;
  final String label;
  final String imagePath;
}

class PinnedBoard {
  const PinnedBoard({
    required this.id,
    required this.title,
    required this.pinCount,
    required this.imagePaths,
  });

  final String id;
  final String title;
  final int pinCount;
  final List<String> imagePaths;
}

class CollectionItem {
  const CollectionItem({
    required this.id,
    required this.title,
    required this.imagePath,
  });

  final String id;
  final String title;
  final String imagePath;
}

class ProfileMedia {
  const ProfileMedia({
    required this.id,
    required this.imagePath,
    this.caption = '',
    this.hashtags = const [],
    this.timeAgo = '',
    this.likeCount = 0,
    this.commentCount = 0,
    this.repostCount = 0,
    this.shareCount = 0,
    this.favoriteCount = 0,
  });

  final String id;
  final String imagePath;

  // Post details. Optional, so the old lists keep working.
  final String caption;
  final List<String> hashtags;
  final String timeAgo;
  final int likeCount;
  final int commentCount;
  final int repostCount;
  final int shareCount;
  final int favoriteCount;

  // Marks the posts that were opened from a profile grid.
  static const postIdPrefix = 'profile:';

  PostItem toPostItem({required ProfileData owner, bool isVideo = false}) {
    // Likes and comments are saved by post id, so the id must be different
    // from the home feed, and different for each person and section.
    final section = isVideo ? 'video' : 'post';

    return PostItem(
      id: '$postIdPrefix${owner.name}:$section:$id',
      profileImage: owner.avatarImage,
      userName: owner.name,
      location: owner.location,
      timeAgo: timeAgo,
      postImage: imagePath,
      likeCount: likeCount,
      commentCount: commentCount,
      commentUserName: owner.name,
      commentText: caption,
      hashtags: hashtags,
      repostCount: repostCount,
      shareCount: shareCount,
      favoriteCount: favoriteCount,
      isVideo: isVideo,
      isReel: isVideo,
    );
  }
}
