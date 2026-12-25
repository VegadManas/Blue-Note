/*
 Plain data for the logged in user's own profile. The Profile screen reads
 everything from here, including which version of the screen to show:
 isNewUser -> true while the user has no posts. A new user sees the follow
              suggestions ("Popular on BlueNote") and empty tab messages. An
              established user will see their posts instead and no suggestions.
 avatarImage can be an asset path or an http URL. Later an API response
 (fromJson) can be mapped into this class.
*/
class ProfileData {
  const ProfileData({
    required this.name,
    required this.userId,
    required this.location,
    required this.bio,
    required this.avatarImage,
    this.followingCount = 0,
    this.followersCount = 0,
    this.likesCount = 0,
    this.postCount = 0,
  });

  final String name;
  final String userId;
  final String location;
  final String bio;
  final String avatarImage;
  final int followingCount;
  final int followersCount;
  final int likesCount;
  final int postCount;

  bool get isNewUser => postCount == 0;
}
