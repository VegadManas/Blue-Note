import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/models/chat_message.dart';

class ChatVideoMessage extends StatelessWidget {
  const ChatVideoMessage({
    super.key,
    required this.message,
    required this.onTap,
  });

  final ChatMessage message;
  final VoidCallback onTap;

  Widget _actionButton(String asset) {
    return Container(
      width: 34,
      height: 34,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(asset, width: 19, height: 19),
    );
  }

  @override
  Widget build(BuildContext context) {
    final large = message.duration == '0:19';

    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            children: [
              _actionButton('assets/icons/chat/video_icon.svg'),
              const SizedBox(height: 4),
              _actionButton('assets/icons/chat/video_call_ened_icon.svg'),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Stack(
          clipBehavior: Clip.none,
          children: [
            GestureDetector(
              onTap: onTap,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  width: large ? 208 : 192,
                  height: large ? 365 : 315,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AppImage(message.images.first),
                      Positioned(
                        left: 11,
                        top: 11,
                        child: Row(
                          children: [
                            SizedBox.square(
                              dimension: 26,
                              child: ClipOval(
                                child: AppImage(message.userImage),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              message.user,
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (message.verified) ...const [
                              SizedBox(width: 4),
                              Icon(
                                Icons.verified,
                                size: 14,
                                color: Color(0xFF2E9BF0),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const Center(
                        child: CircleAvatar(
                          radius: 23,
                          backgroundColor: Colors.black45,
                          child: Icon(
                            Icons.play_arrow_rounded,
                            color: AppColors.white,
                            size: 30,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 12,
                        bottom: 12,
                        child: Text(
                          message.duration,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (message.reaction != null)
              Positioned(
                left: 13,
                bottom: -12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Text(
                    message.reaction!,
                    style: const TextStyle(fontSize: 13),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
