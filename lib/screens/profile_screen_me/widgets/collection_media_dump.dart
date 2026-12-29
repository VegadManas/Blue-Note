/*
 Saved media grid: three columns side by side that each stack their own items.
 Left column = screenshots, middle = videos, right = photos. Every item is
 sorted into its column by CollectionMedia.type and has a small pin icon in
 its top left corner. Full width with a thin gap, like the design.
 Values to change:
 cellAspectRatio -> shape of every cell, width divided by height (default 1.08)
 _pinIcons       -> the pin icon path for each type (all the same for now)
*/
import 'package:bluenote/models/collection_media.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class CollectionMediaDump extends StatelessWidget {
  const CollectionMediaDump({
    super.key,
    required this.items,
    this.cellAspectRatio = 1.08,
    this.onItemTap,
  });

  final List<CollectionMedia> items;
  final double cellAspectRatio;
  final ValueChanged<CollectionMedia>? onItemTap;

  static const double _gap = 1;

  static const _pinIcons = {
    CollectionMediaType.screenshot:
        'assets/icons/profile_screen_collection_ss_pin.svg',
    CollectionMediaType.video:
        'assets/icons/profile_screen_collection_video_pin.svg',
    CollectionMediaType.photo:
        'assets/icons/profile_screen_collection_image_pin.svg',
  };

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _column(CollectionMediaType.screenshot),
        const SizedBox(width: _gap),
        _column(CollectionMediaType.video),
        const SizedBox(width: _gap),
        _column(CollectionMediaType.photo),
      ],
    );
  }

  Widget _column(CollectionMediaType type) {
    final column = items.where((item) => item.type == type);

    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            for (final item in column)
              Padding(
                padding: const EdgeInsets.only(bottom: _gap),
                child: GestureDetector(
                  onTap: () => onItemTap?.call(item),
                  child: AspectRatio(
                    aspectRatio: cellAspectRatio,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        AppImage(item.imagePath),
                        Positioned(
                          left: 6,
                          top: 6,
                          child: SvgPicture.asset(
                            _pinIcons[type]!,
                            width: 17,
                            height: 17,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
