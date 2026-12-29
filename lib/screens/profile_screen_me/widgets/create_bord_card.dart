import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class CreateBoardCard extends StatelessWidget {
  const CreateBoardCard({
    super.key,
    required this.width,
    required this.height,
    this.onTap,
  });

  final double width;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final lineX = width * 0.66;

    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: width,
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.pin_chip_back,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: lineX,
                top: 0,
                bottom: 0,
                child: Container(width: 2, color: AppColors.white),
              ),
              Positioned(
                left: lineX,
                right: 0,
                top: height * 0.8,
                child: Container(height: 2, color: AppColors.white),
              ),
              Center(
                child: ShaderMask(
                  shaderCallback: ((bounds) {
                    return const LinearGradient(
                      colors: [AppColors.primary, AppColors.primary2],
                    ).createShader(bounds);
                  }),
                  // Shrinks only if the words are wider than the card.
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        'Create Board',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
