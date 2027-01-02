import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Returns true through Get.back when Invite is tapped.
class JoinPulseScreen extends StatelessWidget {
  const JoinPulseScreen({super.key, required this.name});

  static const route = '/join-pulse';

  final String name;

  Widget _feature(IconData icon, String title, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            color: Color(0xFFF3E8F7),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 19, color: AppColors.black),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                text,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 13,
                  height: 1.25,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
              onPressed: Get.back,
              icon: const Icon(Icons.close, color: AppColors.black),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (_, box) => SingleChildScrollView(
                  padding: EdgeInsets.only(
                    top: (box.maxHeight * 0.22).clamp(16.0, 170.0),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Container(
                          width: 224,
                          height: 128,
                          padding: const EdgeInsets.all(1.2),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFFFF1200),
                                Color(0xFFFF8A00),
                                Color(0xFFE3E53A),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(13),
                            child: AppImage('assets/images/chat/pulse.png'),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'Join a blend with $name',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _feature(
                        Icons.favorite_border,
                        "See each other's liked videos & posts",
                        'Browse a shared feed of the reels and photo notes '
                            'you and $name have liked on BlueNote.',
                      ),
                      _feature(
                        Icons.sync,
                        'New reels based on the chat',
                        'When you join a blend, reels you send to the chat '
                            'will inform and update the blend for everyone.',
                      ),
                      _feature(
                        Icons.lock_outline,
                        'Invite only',
                        'Each blend is unique to the people who join. You '
                            'can leave a pulse at any time.',
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 11, 24, 25),
                  child: GradientPillButton(
                    label: 'Invite',
                    height: 48,
                    width: double.infinity,
                    fontWeight: FontWeight.w700,
                    colors: const [
                      Color(0xFFFF1200),
                      Color(0xFFFF8A00),
                      Color(0xFFE3E53A),
                    ],
                    onTap: () => Get.back(result: true),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
