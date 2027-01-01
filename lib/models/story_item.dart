enum StoryStatus { normal, add, live, follow }

class StoryItem {
  const StoryItem({
    required this.label,
    required this.imagePath,
    this.additionalImagePaths = const [],
    this.status = StoryStatus.normal,
  });

  final String label;
  final String imagePath;
  final List<String> additionalImagePaths;
  final StoryStatus status;

  List<String> get allImages => [imagePath, ...additionalImagePaths];
}
