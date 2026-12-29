import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScale extends InheritedWidget {
  const NotificationScale({
    super.key,
    required this.scale,
    required super.child,
  });

  final double scale;

  static double of(BuildContext context) {
    final inherited = context
        .dependOnInheritedWidgetOfExactType<NotificationScale>();
    final width = MediaQuery.sizeOf(context).width;
    // Phones follow the screen width (390 is the base design).
    // Wide screens keep the old fixed factor.
    final screenFactor = width >= 600
        ? 1.3
        : (width / 390).clamp(0.82, 1.1).toDouble();

    return (inherited?.scale ?? 1) * screenFactor;
  }

  @override
  bool updateShouldNotify(NotificationScale oldWidget) =>
      scale != oldWidget.scale;
}

class NotificationIcons {
  NotificationIcons._();

  static const mention = 'assets/icons/mentionicon.svg';
  static const repost = 'assets/icons/reposticon.svg';
}

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(12 * s),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16 * s),
          border: Border.all(
            color: AppColors.chipBorder.withValues(alpha: 0.6),
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

class NotificationTypeChip extends StatelessWidget {
  const NotificationTypeChip({
    super.key,
    required this.label,
    required this.background,
    this.iconPath,
    this.icon,
    this.iconColor,
  });

  final String label;
  final Color background;
  final String? iconPath;
  final IconData? icon;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8 * s, vertical: 4 * s),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10 * s),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconPath != null)
            SvgPicture.asset(
              iconPath!,
              width: 18 * s,
              height: 18 * s,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Icon(
                Icons.image_not_supported_outlined,
                size: 18 * s,
                color: AppColors.button,
              ),
            )
          else if (icon != null)
            Icon(icon, size: 18 * s, color: iconColor ?? AppColors.button),
          SizedBox(width: 5 * s),
          Flexible(
            child: ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (bounds) => const LinearGradient(
                colors: [AppColors.primary, AppColors.primary2],
              ).createShader(bounds),
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 12 * s,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The one button style used by Accept, Follow Back and Reply.
class NotificationActionButton extends StatelessWidget {
  const NotificationActionButton({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: 26 * s),
        padding: EdgeInsets.symmetric(horizontal: 12 * s, vertical: 4 * s),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primary2],
          ),
          borderRadius: BorderRadius.circular(20 * s),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 12 * s,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
