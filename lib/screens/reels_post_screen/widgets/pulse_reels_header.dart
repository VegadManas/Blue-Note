import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Header for the shared Pulse feed: back, both avatars, names, more.
class PulseReelsHeader extends StatelessWidget {
  const PulseReelsHeader({
    super.key,
    required this.names,
    required this.avatars,
    required this.onMoreTap,
  });

  final String names;
  final List<String> avatars; // two images
  final VoidCallback onMoreTap;

  Widget _avatar(String image, double size) => SizedBox.square(
    dimension: size,
    child: ClipOval(child: AppImage(image)),
  );

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            IconButton(
              onPressed: Get.back,
              color: AppColors.white,
              icon: const Icon(Icons.arrow_back),
            ),
            SizedBox(
              width: 36,
              height: 34,
              child: Stack(
                children: [
                  Positioned(right: 0, top: 0, child: _avatar(avatars[0], 18)),
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: _avatar(avatars[1], 24),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pulse',
                    style: TextStyle(color: AppColors.white, fontSize: 14),
                  ),
                  Text(
                    names,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onMoreTap,
              color: AppColors.white,
              icon: const Icon(Icons.more_horiz),
            ),
          ],
        ),
      ),
    );
  }
}
