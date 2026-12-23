/*
 TrendPost is plain data for one card in the Trends feed. The card never
 knows where the data came from, so later an API response can be mapped into
 it. imagePath and authorImage can be an asset path or an http(s) URL.
*/
class TrendPost {
  const TrendPost({
    required this.id,
    required this.imagePath,
    required this.title,
    required this.authorName,
    required this.authorImage,
    required this.likeCount,
    this.isLiked = false,
  });

  final String id;
  final String imagePath;
  final String title;
  final String authorName;
  final String authorImage;
  final int likeCount;
  final bool isLiked;
}
