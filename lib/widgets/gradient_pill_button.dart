/*
 Gradient pill button with a text label (Accept, Follow Back, Reply, Apply,
 Save Changes and so on). Shared widget: any screen can use it.
 height            -> minimum height, the pill grows if the text gets bigger
 width             -> null fits the label, double.infinity fills the space
                      (not inside a Row without Expanded)
 fontSize, fontWeight, horizontalPadding -> label size, weight and side space
 colors            -> null uses the app gradient (primary to primary2)
 The text scale is limited to 1.3 so a large phone font setting cannot break
 the layout. A null onTap makes the button do nothing (placeholder).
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
    this.width,
    this.fontSize = 13,
    this.fontWeight = FontWeight.w600,
    this.horizontalPadding = 17,
    this.colors,
  });

  final String label;
  final VoidCallback? onTap;
  final double height;
  final double? width;
  final double fontSize;
  final FontWeight fontWeight;
  final double horizontalPadding;
  final List<Color>? colors;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        constraints: BoxConstraints(minHeight: height),
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colors ?? const [AppColors.primary, AppColors.primary2],
          ),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textScaler: MediaQuery.textScalerOf(context)
                .clamp(maxScaleFactor: 1.3),
            style: TextStyle(
              color: AppColors.white,
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
          ),
        ),
      ),
    );
  }
}
