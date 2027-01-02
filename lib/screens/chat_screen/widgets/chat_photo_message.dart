import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_message_bubble.dart';

class ChatPhotoMessage extends StatelessWidget {
  const ChatPhotoMessage({
    super.key,
    required this.image,
    required this.time,
    required this.onTap,
    required this.onShare,
  });

  final String image;
  final String time;
  final VoidCallback onTap;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const ChatLabel('You sent a photo'),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ChatCircleButton(onTap: onShare),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onTap,
              child: Container(
                width: 226,
                height: 282,
                clipBehavior: Clip.antiAlias,
                foregroundDecoration: BoxDecoration(
                  border: Border.all(color: Colors.white54),
                  borderRadius: BorderRadius.circular(24),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppImage(image),
                    Positioned(
                      right: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          time,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
