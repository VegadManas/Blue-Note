import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bluenote/theme/app_colors.dart';

class PillButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool filled;
  final IconData? icon;
  final String? svgAsset;
  final double iconSize;

  const PillButton({
    super.key,
    required this.text,
    required this.onTap,
    this.filled = false,
    this.icon,
    this.svgAsset,
    this.iconSize = 18,
  });

  @override
  Widget build(BuildContext context) {
    final contentColor = filled ? AppColors.white : AppColors.black;
    Widget? leading;

    if (svgAsset != null) {
      leading = SvgPicture.asset(
        svgAsset!,
        width: iconSize,
        height: iconSize,
        colorFilter: ColorFilter.mode(contentColor, BlendMode.srcIn),
      );
    } else if (icon != null) {
      leading = Icon(icon, size: iconSize, color: contentColor);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: filled ? null : AppColors.chipBackground,
          gradient: filled
              ? const LinearGradient(
                  colors: [AppColors.primary, AppColors.primary2],
                )
              : null,
          border: filled ? null : Border.all(color: AppColors.chipBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[leading, const SizedBox(width: 6)],
            Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: contentColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
