/*
 A row of small round pictures that overlap each other (the same look as the
 liker pictures in the "Likes & Saves" notification). Shared widget.
 avatars    -> asset paths or URLs, the first one is at the left
 size       -> width and height of each picture
 overlap    -> distance between the left edges of two pictures (smaller means
               more overlap)
 maxVisible -> how many pictures are drawn at most
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class AvatarStack extends StatelessWidget {
  const AvatarStack({
    super.key,
    required this.avatars,
    this.size = 24,
    this.overlap = 16,
    this.maxVisible = 3,
    this.borderColor = AppColors.white,
    this.borderWidth = 1.5,
  });

  final List<String> avatars;
  final double size;
  final double overlap;
  final int maxVisible;
  final Color borderColor;
  final double borderWidth;

  @override
  Widget build(BuildContext context) {
    final shown = avatars.take(maxVisible).toList();
    if (shown.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: size,
      width: size + (shown.length - 1) * overlap,
      child: Stack(
        children: [
          for (var i = 0; i < shown.length; i++)
            Positioned(
              left: i * overlap,
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: borderColor, width: borderWidth),
                ),
                child: ClipOval(child: AppImage(shown[i])),
              ),
            ),
        ],
      ),
    );
  }
}
