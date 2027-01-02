import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Paints the BlueNote gradient over an icon or text.
class ChatGradient extends StatelessWidget {
  const ChatGradient({super.key, required this.child});

  static const gradient = LinearGradient(
    colors: [AppColors.primary2, AppColors.primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  final Widget child;

  @override
  Widget build(BuildContext context) => ShaderMask(
    blendMode: BlendMode.srcIn,
    shaderCallback: gradient.createShader,
    child: child,
  );
}
