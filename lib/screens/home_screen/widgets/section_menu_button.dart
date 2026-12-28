/*
 Three dots button for a feed section. Tapping it shows the "Hide all" popup
 (assets/icons/hide.svg, which already has the dark pill and the text).
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class SectionMenuButton extends StatelessWidget {
  const SectionMenuButton({super.key, this.onHideAll});

  final VoidCallback? onHideAll;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<bool>(
      tooltip: 'More',
      onSelected: (_) => onHideAll?.call(),
      // Only the SVG is visible, so the menu box itself is see-through.
      color: Colors.transparent,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      menuPadding: EdgeInsets.zero,
      offset: const Offset(0, 26),
      itemBuilder: (_) => [
        PopupMenuItem<bool>(
          value: true,
          height: 34,
          padding: EdgeInsets.zero,
          child: Align(
            alignment: Alignment.centerRight,
            child: SvgPicture.asset(
              'assets/icons/hide.svg',
              width: 69,
              height: 34,
              semanticsLabel: 'Hide all',
            ),
          ),
        ),
      ],
      child: const Icon(Icons.more_horiz, color: AppColors.black),
    );
  }
}
