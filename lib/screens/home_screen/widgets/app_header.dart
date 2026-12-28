import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    this.hasUnreadNotifications = false,
    this.onMenuTap,
  });

  final bool hasUnreadNotifications;
  final VoidCallback? onMenuTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      color: AppColors.white,
      child: Row(
        children: [
          if (MediaQuery.sizeOf(context).width >= 900)
            const SizedBox(width: 48) // keeps the title centred
          else
            IconButton(
              onPressed: onMenuTap,
              color: AppColors.black,
              icon: SvgPicture.asset(
                "assets/icons/header_icon/menu.svg",
                width: 14,
                height: 14,
              ),
            ),
          Expanded(
            child: Center(
              child: ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) => const LinearGradient(
                  colors: [AppColors.logoStart, AppColors.logoEnd],
                ).createShader(bounds),
                child: const Text(
                  'BlueNote',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.notification);
            },
            color: AppColors.black,
            icon: SvgPicture.asset(
              "assets/icons/header_icon/notification.svg",
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }
}
