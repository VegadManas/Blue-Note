import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class MediaItem {
  const MediaItem(this.path, [this.duration]);

  final String path;
  final String? duration; // null = photo

  bool get isVideo => duration != null;
}

const _p = 'assets/images/posts';

// Dummy gallery. Videos use a picture as their thumbnail.
const _gallery = [
  MediaItem('$_p/post_1.jpg'),
  MediaItem('$_p/video6.jpg', '0:19'),
  MediaItem('$_p/post_2.jpg'),
  MediaItem('$_p/post_3.jpg'),
  MediaItem('$_p/post_4.jpg'),
  MediaItem('$_p/video1.jpg', '0:32'),
  MediaItem('$_p/post_5.jpg'),
  MediaItem('$_p/post_8.jpg'),
  MediaItem('$_p/video4.jpg', '1:04'),
  MediaItem('$_p/post_9.jpg'),
  MediaItem('$_p/post_10.jpg'),
  MediaItem('$_p/post_12.jpg'),
];

/// Returns the picked items in the order they were selected, or null.
Future<List<MediaItem>?> showMediaPickerSheet() {
  return Get.bottomSheet<List<MediaItem>>(
    const _MediaPickerSheet(),
    isScrollControlled: true,
  );
}

class _MediaPickerSheet extends StatefulWidget {
  const _MediaPickerSheet();

  @override
  State<_MediaPickerSheet> createState() => _MediaPickerSheetState();
}

class _MediaPickerSheetState extends State<_MediaPickerSheet> {
  final List<MediaItem> _selected = [];
  String _filter = 'Recents';
  bool _hd = false;

  void _toggle(MediaItem item) {
    setState(() {
      if (!_selected.remove(item)) _selected.add(item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final items = _gallery.where((item) {
      if (_filter == 'Photos') return !item.isVideo;
      if (_filter == 'Videos') return item.isVideo;
      return true;
    }).toList();

    return Material(
      color: AppColors.white,
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.75,
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              // Drag handle.
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 10, bottom: 4),
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: PopupMenuButton<String>(
                  color: AppColors.white,
                  onSelected: (value) => setState(() => _filter = value),
                  itemBuilder: (_) => [
                    for (final name in const ['Recents', 'Photos', 'Videos'])
                      PopupMenuItem(value: name, child: Text(name)),
                  ],
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _filter,
                          style: const TextStyle(
                            color: AppColors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down,
                          color: AppColors.black,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.zero,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 2,
                  ),
                  itemCount: items.length,
                  itemBuilder: (_, i) => _tile(items[i]),
                ),
              ),
              _bottomBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(MediaItem item) {
    final number = _selected.indexOf(item) + 1; // 0 = not selected

    return GestureDetector(
      onTap: () => _toggle(item),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppImage(item.path),
          if (number > 0) const ColoredBox(color: Color(0x33000000)),
          Positioned(
            top: 6,
            right: 6,
            child: Container(
              width: 22,
              height: 22,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: number > 0 ? AppColors.button : Colors.black26,
                border: Border.all(color: AppColors.white, width: 1.5),
              ),
              child: number > 0
                  ? Text(
                      '$number',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    )
                  : null,
            ),
          ),
          if (item.isVideo)
            Positioned(
              right: 6,
              bottom: 6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  item.duration!,
                  style: const TextStyle(color: AppColors.white, fontSize: 11),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    final count = _selected.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '$count selected',
              style: const TextStyle(
                color: AppColors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => setState(() => _hd = !_hd),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: _hd ? AppColors.chipBorder : AppColors.chipBackground,
                border: Border.all(color: AppColors.chipBorder),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Text(
                'HD',
                style: TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Opacity(
            opacity: count == 0 ? 0.5 : 1,
            child: GestureDetector(
              onTap: count == 0 ? null : () => Get.back(result: _selected),
              child: Container(
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.primary2],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Text(
                      'Send ($count)',
                      style: const TextStyle(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.send, size: 16, color: AppColors.white),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
