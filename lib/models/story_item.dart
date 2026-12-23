/*
 StoryStatus decides how a story bubble looks:
 normal -> purple ring, no badge
 add    -> purple ring, "+" badge (your own story)
 live   -> red ring, broadcast badge
 follow -> purple ring, "add person" badge
 StoryItem is plain data. Later an API response can be mapped into it.
*/
enum StoryStatus { normal, add, live, follow }

class StoryItem {
  const StoryItem({
    required this.label,
    required this.imagePath,
    this.status = StoryStatus.normal,
  });

  final String label;
  final String imagePath;
  final StoryStatus status;
}
