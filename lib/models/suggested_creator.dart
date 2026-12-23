/*
 SuggestedCreator is plain data for one card in the "Popular on BlueNote"
 section. It is separate from PostItem because a suggested creator is a
 person to follow, not a post. Later an API response can be mapped into it.
 hasStory decides the ring colour around the profile picture.
*/
class SuggestedCreator {
  const SuggestedCreator({
    required this.id,
    required this.profileImage,
    required this.name,
    required this.subtitle,
    this.isVerified = false,
    this.hasStory = true,
  });

  final String id;
  final String profileImage;
  final String name;
  final String subtitle;
  final bool isVerified;
  final bool hasStory;
}
