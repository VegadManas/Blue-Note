/*
 Plain data for one card in the "Suggested Videos" row. thumbnailImage is the
 picture shown on the card, authorName is shown as "@name" with the small
 round authorImage, and the caption is "title . timeAgo". All images can be
 an asset path or an http URL, so an API can fill them later.
*/
class SuggestedVideo {
  const SuggestedVideo({
    required this.id,
    required this.thumbnailImage,
    required this.authorName,
    required this.authorImage,
    required this.title,
    required this.timeAgo,
  });

  final String id;
  final String thumbnailImage;
  final String authorName;
  final String authorImage;
  final String title;
  final String timeAgo;
}
