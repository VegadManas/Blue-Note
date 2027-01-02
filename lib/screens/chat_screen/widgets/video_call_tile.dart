import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Call notice for both video and audio calls.
class VideoCallTile extends StatelessWidget {
  const VideoCallTile({
    super.key,
    required this.ended,
    required this.time,
    this.isAudio = false,
  });

  final bool ended;
  final String time;
  final bool isAudio;

  @override
  Widget build(BuildContext context) {
    final icon = isAudio
        ? (ended ? 'call_end' : 'call_icon')
        : (ended ? 'video_call_end_icon' : 'video_icon');

    return Container(
      width: 167,
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 17,
            backgroundColor: const Color(0xFFDCDCDC),
            child: SvgPicture.asset(
              'assets/icons/chat/$icon.svg',
              width: 19,
              height: 19,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  child: Text(
                    '${isAudio ? 'Audio' : 'Video'} call ${ended ? 'ended' : 'started'}',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(color: AppColors.black, fontSize: 9),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
