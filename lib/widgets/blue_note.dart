import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class BlueNoteLogo extends StatelessWidget {
  const BlueNoteLogo({super.key, this.imageSize = 80, this.fontSize = 28});

  final double imageSize;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/logo-1.png',
          width: imageSize,
          height: imageSize,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
        ),
        const SizedBox(height: 16),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: (bounds) => const LinearGradient(
            colors: [AppColors.logoStart, AppColors.logoEnd],
          ).createShader(bounds),
          child: Text(
            'BlueNote',
            style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
