class Board {
  final String id;
  final String name;
  final List<String> images; // 1 big image + 2 small ones
  final bool isPinned;
  final bool isPrivate;

  const Board({
    required this.id,
    required this.name,
    this.images = const [],
    this.isPinned = false,
    this.isPrivate = false,
  });
}
