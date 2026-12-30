enum StoryType { highlight, live }

/// One story = one progress bar.
class StorySlide {
  final String imagePath; // background photo
  final String date;
  final String? stickerImage; // leave out to hide the sticker

  const StorySlide({
    required this.imagePath,
    required this.date,
    this.stickerImage,
  });
}
