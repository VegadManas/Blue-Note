import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ChatHeader extends StatelessWidget {
  const ChatHeader({
    super.key,
    required this.name,
    required this.avatar,
    required this.onCall,
    required this.onPulse,
  });

  final String name;
  final String avatar;
  final ValueChanged<bool> onCall; // true = audio call
  final VoidCallback onPulse;

  Widget _svg(String icon, [double size = 23]) => SvgPicture.asset(
    'assets/icons/chat/$icon.svg',
    width: size,
    height: size,
  );

  PopupMenuItem<bool> _item(bool isAudio, String icon, String label) {
    return PopupMenuItem(
      value: isAudio,
      child: Row(
        children: [
          _svg(icon, 20),
          const SizedBox(width: 12),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          IconButton(
            onPressed: Get.back,
            icon: const Icon(Icons.arrow_back, color: AppColors.black),
          ),
          Stack(
            children: [
              SizedBox.square(
                dimension: 36,
                child: ClipOval(child: AppImage(avatar)),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.link,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Text(
                  '@linnea_kyoto · Active now',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onPulse,
            visualDensity: VisualDensity.compact,
            icon: _svg('pulse_icon'),
          ),
          PopupMenuButton<bool>(
            onSelected: onCall,
            position: PopupMenuPosition.under,
            color: AppColors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            icon: _svg('video_icon'),
            itemBuilder: (_) => [
              _item(false, 'video_icon', 'Video call'),
              _item(true, 'call_icon', 'Audio call'),
            ],
          ),
        ],
      ),
    );
  }
}
