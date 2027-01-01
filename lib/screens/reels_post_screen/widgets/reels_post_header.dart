import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Back button on the left, mute and three dots on the right.
class ReelsPostHeader extends StatelessWidget {
  const ReelsPostHeader({
    super.key,
    required this.color,
    required this.onMoreTap,
    required this.isMuted,
    required this.onMuteTap,
    this.showMuteButton = true,
    
  });

  final Color color;
  final VoidCallback onMoreTap;
  final bool isMuted;
  final VoidCallback onMuteTap;
  final bool showMuteButton;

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
              color: color,
              icon: const Icon(Icons.arrow_back),
            ),
            const Spacer(),

            if (showMuteButton)
              IconButton(
                onPressed: onMuteTap,
                color: color,
                icon: Icon(isMuted ? Icons.volume_off : Icons.volume_up),
              ),

            IconButton(
              onPressed: onMoreTap,
              color: color,
              icon: const Icon(Icons.more_horiz),
            ),
          ],
        ),
      ),
    );
  }
}
