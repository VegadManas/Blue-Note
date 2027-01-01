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
  */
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
  const ProfileMedia({required this.id, required this.imagePath});

  final String id;
  final String imagePath;
}
