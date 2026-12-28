class Collection {
  final String id;
  final String name;
  final String imagePath;
  final Map<String, int> counts; // e.g. {'photos': 18, 'reels': 6}
  final List<String> tags;
  final DateTime updatedAt;
  final bool isPinned;
  final bool isLocked;

  const Collection({
    required this.id,
    required this.name,
    required this.updatedAt,
    this.imagePath = '',
    this.counts = const {},
    this.tags = const [],
    this.isPinned = false,
    this.isLocked = false,
  });

  String get summary => counts.isEmpty
      ? 'No items yet'
      : counts.entries.map((e) => '${e.value} ${e.key}').join(' · ');

  String get status {
    final age = DateTime.now().difference(updatedAt);
    final time = age.inMinutes < 1
        ? 'just now'
        : age.inHours < 1
        ? '${age.inMinutes}m ago'
        : age.inDays < 1
        ? '${age.inHours}h ago'
        : age.inDays < 7
        ? '${age.inDays}d ago'
        : '${age.inDays ~/ 7}w ago';
    return isLocked ? 'Private · $time' : 'Updated $time';
  }

  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return name.toLowerCase().contains(q) ||
        tags.any((tag) => tag.toLowerCase().contains(q));
  }
}
