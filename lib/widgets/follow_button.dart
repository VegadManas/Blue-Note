import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class FollowButton extends StatelessWidget {
  const FollowButton({
    super.key,
    required this.isFollowing,
    required this.onTap,
    this.height = 30,
    this.fontSize = 13,
    this.horizontalPadding = 17,
  });

  final bool isFollowing;
  final VoidCallback? onTap;
  final double height;
  final double fontSize;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    const gradient = LinearGradient(
      colors: [AppColors.primary, AppColors.primary2],
    );

    return GestureDetector(
      onTap: onTap,
      child: isFollowing
          ? Container(
              height: height,
              padding: const EdgeInsets.all(1.3),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
                child: ShaderMask(
                  shaderCallback: (bounds) => gradient.createShader(bounds),
                  child: Text(
                    'Following',
                    textScaler: MediaQuery.textScalerOf(context)
                        .clamp(maxScaleFactor: 1.3),
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: fontSize,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            )
          : Container(
              height: height,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(height / 2),
              ),
              child: Text(
                'Follow',
                textScaler: MediaQuery.textScalerOf(context)
                    .clamp(maxScaleFactor: 1.3),
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
    );
  }
}
