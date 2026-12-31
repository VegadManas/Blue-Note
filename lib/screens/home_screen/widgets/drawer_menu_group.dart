/*
 One block of the drawer: an optional small uppercase heading and a white
 rounded card that holds the rows, with thin lines between them. Used for
 every section in AppDrawer. Row colour comes from DrawerMenuItem.style.
 Accent (Switch accounts) and danger (Log out) rows use built-in icons,
 all other rows use their SVG.
*/
import 'package:bluenote/models/drawer_menu_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class DrawerMenuGroup extends StatelessWidget {
  const DrawerMenuGroup({super.key, required this.items, this.title});

  final List<DrawerMenuItem> items;
  final String? title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
            child: Text(
              title!.toUpperCase(),
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 12,
                letterSpacing: 0.6,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        Material(
          color: AppColors.white,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: AppColors.chipBorder.withValues(alpha: 0.6),
            ),
          ),
          child: Column(
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    color: AppColors.chipBorder.withValues(alpha: 0.5),
                  ),
                _MenuRow(item: items[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.item});

  final DrawerMenuItem item;

  Color get _textColor {
    switch (item.style) {
      case DrawerItemStyle.accent:
        return AppColors.button;
      case DrawerItemStyle.danger:
        return AppColors.danger;
      case DrawerItemStyle.normal:
        return AppColors.black;
    }
  }

  Widget get _leading {
    switch (item.style) {
      case DrawerItemStyle.accent:
        return Icon(Icons.swap_horiz, size: 22, color: _textColor);
      case DrawerItemStyle.danger:
        return Icon(Icons.logout, size: 22, color: _textColor);
      case DrawerItemStyle.normal:
        return SvgPicture.asset(
          item.iconPath,
          width: 22,
          height: 22,
          colorFilter: item.title == 'Creator Center'
              ? const ColorFilter.mode(Colors.black, BlendMode.srcIn)
              : null,
        );
    }
  }

  @override
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            _leading,
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _textColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (item.trailingText != null)
              Text(
                item.trailingText!,
                style: const TextStyle(color: AppColors.muted, fontSize: 13),
              )
            else if (item.showChevron)
              const Icon(Icons.chevron_right, size: 20, color: AppColors.black),
          ],
        ),
      ),
    );
  }
}
