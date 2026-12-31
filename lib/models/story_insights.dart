/*
 Plain data for the Story Insights screen.
 StoryInsights    -> the numbers of one story. Interactions, navigation and
                     profile activity are worked out from the other numbers,
                     so they always add up. followerViewsPercent and
                     followerInteractionsPercent are 0 to 100 (the rest of the
                     ring is "non-followers").
 StoryActivityItem-> one user who reacted to the story (one item per user).
                     The isCommented / isStoryReplied / isLiked flags decide
                     which section of the Activity tab shows them.
 For the API: change the keys in fromJson to match the response.
*/
class StoryInsights {
  const StoryInsights({
    this.views = 0,
    this.viewers = 0,
    this.followerViewsPercent = 100,
    this.followerInteractionsPercent = 100,
    this.likes = 0,
    this.replies = 0,
    this.shares = 0,
    this.exited = 0,
    this.forwards = 0,
    this.nextStory = 0,
    this.profileVisits = 0,
    this.follows = 0,
  });

  final int views;
  final int viewers;
  final double followerViewsPercent;
  final double followerInteractionsPercent;
  final int likes;
  final int replies;
  final int shares;
  final int exited;
  final int forwards;
  final int nextStory;
  final int profileVisits;
  final int follows;

  int get interactions => likes + replies + shares;
  int get navigation => exited + forwards + nextStory;
  int get profileActivity => profileVisits + follows;
}

class StoryActivityItem {
  const StoryActivityItem({
    required this.userId,
    required this.username,
    required this.avatarImage,
    this.fullName = '',
    this.isCommented = false,
    this.commentText = '',
    this.commentTime = '',
    this.isStoryReplied = false,
    this.replyText = '',
    this.isLiked = false,
  });

  factory StoryActivityItem.fromJson(Map<String, dynamic> json) {
    return StoryActivityItem(
      userId: json['userId']?.toString() ?? '',
      username: json['username'] as String? ?? '',
      avatarImage: json['avatarImage'] as String? ?? '',
      fullName: json['fullName'] as String? ?? '',
      isCommented: json['isCommented'] == true,
      commentText: json['commentText'] as String? ?? '',
      commentTime: json['commentTime'] as String? ?? '',
      isStoryReplied: json['isStoryReplied'] == true,
      replyText: json['replyText'] as String? ?? '',
      isLiked: json['isLiked'] == true,
    );
  }

  final String userId;
  final String username;
  final String avatarImage;
  final String fullName;
  final bool isCommented;
  final String commentText;
  final String commentTime;
  final bool isStoryReplied;
  final String replyText;
  final bool isLiked;
}
