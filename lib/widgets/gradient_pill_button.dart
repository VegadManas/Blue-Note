/*
 Small gradient pill button with a text label (Accept, Follow Back, Reply and
 so on). Shared widget: any screen can use it for a plain label button.
 height            -> minimum height, the pill grows if the text gets bigger
 fontSize          -> label size
 horizontalPadding -> space to the left and right of the label
 Colours are the app gradient (primary to primary2). The text scale is limited
 to 1.3 so a large phone font setting cannot break the layout.
 A null onTap makes the button do nothing (placeholder).
 For the Follow / Following pair use FollowButton.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class GradientPillButton extends StatelessWidget {
  const GradientPillButton({
    super.key,
    required this.label,
    this.onTap,
    this.height = 30,
    this.fontSize = 13,
    this.horizontalPadding = 17,
  });

  final String label;
  final VoidCallback? onTap;
  final double height;
  final double fontSize;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primary2],
          ),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            maxLines: 1,
            textScaler: MediaQuery.textScalerOf(context)
                .clamp(maxScaleFactor: 1.3),
            style: TextStyle(
              color: AppColors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
