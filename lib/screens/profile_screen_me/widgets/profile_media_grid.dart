/*
 Three column grid of square pictures with a thin gap, used by the Posts,
 Collects (Photos and Video) and Draft tabs. It is a SLIVER, so it goes
 straight into the screen's CustomScrollView and only builds the squares that
 are on screen (good for long lists and later infinite scrolling).
 showCameraCell puts a dark "camera" square first (used in Draft to add a new
 draft). onItemTap and onCameraTap are the places for the actions.
*/
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class ProfileMediaGrid extends StatelessWidget {
  const ProfileMediaGrid({
    super.key,
    required this.items,
    this.showCameraCell = false,
    this.onItemTap,
    this.onCameraTap,
  });

  final List<ProfileMedia> items;
  final bool showCameraCell;
  final ValueChanged<ProfileMedia>? onItemTap;
  final VoidCallback? onCameraTap;

  static const double _gap = 1.5;

  @override
  Widget build(BuildContext context) {
    final offset = showCameraCell ? 1 : 0;

    return SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.sizeOf(context).width >= 900 ? 5 : 3,
        mainAxisSpacing: _gap,
        crossAxisSpacing: _gap,
      ),
      delegate: SliverChildBuilderDelegate((context, index) {
        if (showCameraCell && index == 0) {
          return GestureDetector(
            onTap: onCameraTap,
            child: Container(
              color: AppColors.muted,
              alignment: Alignment.center,
              child: const Icon(
                Icons.photo_camera_outlined,
                color: AppColors.white,
                size: 36,
              ),
            ),
          );
        }
        final item = items[index - offset];
        return GestureDetector(
          onTap: () => onItemTap?.call(item),
          child: AppImage(item.imagePath),
        );
      }, childCount: items.length + offset),
    );
  }
}
