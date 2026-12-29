/*
 Plain data for one item in the saved media grid on the All Collections
 screen. type decides the column and the pin: screenshots go in the left
 column, videos in the middle and photos on the right. imagePath can be an
 asset path or an http URL. Later an API response can be mapped into this.
*/
enum CollectionMediaType { screenshot, video, photo }

class CollectionMedia {
  const CollectionMedia({
    required this.id,
    required this.imagePath,
    required this.type,
  });

  final String id;
  final String imagePath;
  final CollectionMediaType type;
}
