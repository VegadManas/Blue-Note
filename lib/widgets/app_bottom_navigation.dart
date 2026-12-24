import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Bottom bar: Home, Trends, centre "+" button, Messages, Me.
/// Indexes: 0 Home, 1 Trends, 2 Messages, 3 Me (the "+" button has its own tap).
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.onCreateTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onCreateTap;

  @override
  Widget build(BuildContext context) {
    final String path = "assets/icons/bottom_nav";
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1, // stops the bar from filling the screen height
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: SizedBox(
              height: 64,
              child: Row(
                children: [
                  _item(0, 'Home', svgPath: "$path/homeicon.svg"),
                  _item(1, 'Trends', svgPath: "$path/trendsicon.svg"),
                  Expanded(
                    child: Center(child: _CreateButton(onTap: onCreateTap)),
                  ),
                  _item(2, 'Messages', svgPath: "$path/message.svg"),
                  _item(3, 'Me', svgPath: "$path/meprofileicon.svg"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(int index, String label, {IconData? icon, String? svgPath}) {
    final color = currentIndex == index ? AppColors.button : AppColors.text;

    return Expanded(
      child: InkWell(
        onTap: () => onTap(index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            svgPath != null
                ? SvgPicture.asset(
                    svgPath,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                  )
                : Icon(icon, color: color, size: 26),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateButton extends StatelessWidget {
  const _CreateButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 42,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primary2],
          ),
          borderRadius: BorderRadius.circular(21),
        ),
        child: const Icon(Icons.add, color: AppColors.white, size: 28),
      ),
    );
  }
}
