import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Phone: bottom bar (Home, Trends, "+", Messages, Me).
/// PC (vertical: true): left side bar (Home, Trends, Messages, Me, "+").
/// Indexes: 0 Home, 1 Trends, 2 Messages, 3 Me.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.onCreateTap,
    this.vertical = false,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final VoidCallback? onCreateTap;
  final bool vertical;

  static const _path = 'assets/icons/bottom_nav';

  @override
  Widget build(BuildContext context) {
    final home = _item(0, 'Home', '$_path/homeicon.svg');
    final trends = _item(1, 'Trends', '$_path/trendsicon.svg');
    final messages = _item(2, 'Messages', '$_path/message.svg');
    final me = _item(3, 'Me', '$_path/meprofileicon.svg');
    final create = _CreateButton(onTap: onCreateTap);

    if (vertical) {
      return Container(
        width: 68,
        height: double.infinity,
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(right: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          right: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Column(
                    children: [
                      for (final item in [home, trends, messages, me])
                        SizedBox(
                          height: 72,
                          width: double.infinity,
                          child: item,
                        ),
                      const SizedBox(height: 12),
                      create,
                    ],
                  ),
                ),
              ),
              // Menu button at the very bottom.
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: IconButton(
                  tooltip: 'Menu',
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  icon: SvgPicture.asset(
                    'assets/icons/header_icon/menu.svg',
                    width: 18,
                    height: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final screenWidth = MediaQuery.sizeOf(context).width;

    return Align(
      alignment: Alignment.bottomCenter,
      heightFactor: 1,
      child: Container(
        width: screenWidth >= 600 ? screenWidth * 0.6 : screenWidth,
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 64,
            child: Row(
              children: [
                Expanded(child: home),
                Expanded(child: trends),
                Expanded(child: Center(child: create)),
                Expanded(child: messages),
                Expanded(child: me),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(int index, String label, String svgPath) {
    final color = currentIndex == index ? AppColors.button : AppColors.black;

    return InkWell(
      onTap: () => onTap(index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            svgPath,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            // Labels grow up to 1.3x, which fits the 64 px bar.
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.3,
              // Shrinks a long label only if it is wider than its space.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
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
