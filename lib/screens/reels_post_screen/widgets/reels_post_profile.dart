import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/follow_button.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar, name and Follow button.
class ReelsPostProfile extends StatelessWidget {
  const ReelsPostProfile({
    super.key,
    required this.image,
    required this.name,
    required this.isFollowing,
    required this.onProfileTap,
    required this.onFollowTap,
  });

  final String image;
  final String name;
  final bool isFollowing;
  final VoidCallback onProfileTap;
  final VoidCallback onFollowTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: GestureDetector(
            onTap: onProfileTap,
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(
                  child: SizedBox.square(dimension: 36, child: AppImage(image)),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        FollowButton(isFollowing: isFollowing, onTap: onFollowTap),
      ],
    );
  }
}
