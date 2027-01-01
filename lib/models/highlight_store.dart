import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/sotry_slide.dart';
import 'package:flutter/foundation.dart';

/// Highlight folders shared by the profile and story screens.
/// Kept in memory until the app closes. Replace with API calls later.
class HighlightStore {
  static final folders = ValueNotifier<List<ProfileHighlight>>(const [
    ProfileHighlight(
      id: '1',
      label: 'Designs',
      imagePath: 'assets/images/posts/video1.jpg',
    ),
    ProfileHighlight(
      id: '2',
      label: 'Clothes',
      imagePath: 'assets/images/posts/video2.jpg',
    ),
    ProfileHighlight(
      id: '3',
      label: 'home',
      imagePath: 'assets/images/posts/post_15.jpg',
    ),
  ]);

  static final _stories = <String, List<StorySlide>>{};

  /// Stories of one folder. A mock folder starts with its cover picture.
  static List<StorySlide> storiesOf(ProfileHighlight folder) =>
      _stories.putIfAbsent(
        folder.id,
        () => [StorySlide(imagePath: folder.imagePath, date: '2w')],
      );

  static void create(String name, String cover, List<StorySlide> stories) {
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    _stories[id] = List.of(stories);
    folders.value = [
      ...folders.value,
      ProfileHighlight(id: id, label: name, imagePath: cover),
    ];
  }

  static void addTo(ProfileHighlight folder, List<StorySlide> stories) {
    final saved = storiesOf(folder);
    // The same picture is not added twice.
    saved.addAll(
      stories.where((s) => saved.every((old) => old.imagePath != s.imagePath)),
    );
  }

  /// Removes one story. A folder with no story left is removed too.
  static void removeAt(ProfileHighlight folder, int index) {
    final saved = storiesOf(folder);
    if (index < saved.length) saved.removeAt(index);
    if (saved.isEmpty) {
      folders.value = [
        for (final item in folders.value)
          if (item.id != folder.id) item,
      ];
    }
  }
}
