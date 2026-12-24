/*
 Small pile of tilted photo cards, shown floating in the corner of the
 Message screen. The first item in the list is the card on top and shows the
 friend's round profile picture in its top left corner. The next items sit
 behind it, turned the other way and peeking out at the bottom right, so
 adding more instances makes the pile thicker. Values to change:
 size       -> width and height of the cards (default 104)
 maxVisible -> how many cards are drawn in the pile (default 3)
 visibleFraction -> how much of the pile is on screen. 0.5 means half in and
                half out past the right edge, 1 means fully on screen
 onTap      -> what happens when the pile is tapped (nothing yet)
*/
import 'dart:math' as math;

import 'package:bluenote/models/instance_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class InstanceStack extends StatelessWidget {
  const InstanceStack({
    super.key,
    required this.instances,
    this.size = 104,
    this.maxVisible = 3,
    this.visibleFraction = 0.5,
    this.onTap,
  });

  final List<InstanceItem> instances;
  final double size;
  final int maxVisible;
  final double visibleFraction;
  final VoidCallback? onTap;

  static const _angles = [-0.2, 0.16, -0.1];
  static const _shift = 8.0;

  @override
  Widget build(BuildContext context) {
    if (instances.isEmpty) return const SizedBox.shrink();

    final count = math.min(instances.length, maxVisible);
    final extra = _shift * (count - 1);

    final pileSize = size + extra + 16;

    return Transform.translate(
      offset: Offset(pileSize * (1 - visibleFraction), 0),
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: pileSize,
          height: pileSize,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (var i = count - 1; i >= 0; i--)
                Positioned(
                  left: 8 + i * _shift,
                  top: 8 + i * _shift * 0.8,
                  child: Transform.rotate(
                    angle: _angles[i % _angles.length],
                    child: _InstanceCard(
                      item: instances[i],
                      size: size,
                      showProfile: i == 0,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InstanceCard extends StatelessWidget {
  const _InstanceCard({
    required this.item,
    required this.size,
    required this.showProfile,
  });

  final InstanceItem item;
  final double size;
  final bool showProfile;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size * 0.3),
              border: Border.all(color: AppColors.white, width: 3),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40000000),
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: AppImage(item.postImage),
          ),
          if (showProfile)
            Positioned(
              left: -8,
              top: -8,
              child: Container(
                width: size * 0.32,
                height: size * 0.32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 2),
                ),
                child: ClipOval(child: AppImage(item.profileImage)),
              ),
            ),
        ],
      ),
    );
  }
}
