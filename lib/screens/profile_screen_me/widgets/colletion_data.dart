// One shared list, used by the All Collections screen and the save sheet.
// Mock data. Replace with the API response later.
// on save_colletion_sheet and all colletion screen
import 'package:bluenote/models/collection.dart';

const _dir = 'assets/images/posts';

Collection _mock(
  String id,
  String name,
  int post,
  Map<String, int> counts,
  Duration age, {
  bool isPinned = false,
  bool isLocked = false,
}) => Collection(
  id: id,
  name: name,
  imagePath: '$_dir/post_$post.jpg',
  counts: counts,
  updatedAt: DateTime.now().subtract(age),
  isPinned: isPinned,
  isLocked: isLocked,
);

final allCollections = <Collection>[
  _mock(
    '1',
    'Home Decor',
    5,
    {'photos': 18, 'reels': 6},
    const Duration(hours: 2),
    isPinned: true,
  ),
  _mock(
    '2',
    'Anime',
    12,
    {'photos': 22, 'reels': 9},
    const Duration(days: 1),
    isLocked: true,
  ),
  _mock(
    '3',
    'IOT',
    2,
    {'notes': 7, 'schematics': 2},
    const Duration(days: 3),
    isPinned: true,
  ),
  _mock('4', 'Kyoto Cafes', 1, {
    'photos': 9,
    'reels': 2,
  }, const Duration(days: 5)),
  _mock('5', 'Synth & Lo-Fi', 7, {'audio reels': 6}, const Duration(days: 7)),
  _mock('6', '35mm Frames', 4, {'film notes': 3}, const Duration(days: 14)),
];
