/*
 The four category tiles under the search bar: Primary, Groups, Unread and
 Requests. They scroll sideways, so the last tile can run off the right edge
 like in the design. The selected tile has the purple to blue gradient and a
 white icon box. The parent keeps the selected category and gets onSelected.
 Values to change:
 tileHeight -> height of the tiles (default 76)
 tileWidth  -> width of the tiles (default 114)
 _tabs      -> every tab has its own iconPath, change each one there. The icon
               is not recoloured, so it looks the same when selected or not.
*/
import 'package:bluenote/models/message_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class MessageCategoryTabs extends StatelessWidget {
  const MessageCategoryTabs({
    super.key,
    required this.selected,
    required this.onSelected,
    this.tileWidth = 114,
    this.tileHeight = 76,
  });

  final MessageCategory selected;
  final ValueChanged<MessageCategory> onSelected;
  final double tileWidth;
  final double tileHeight;

  static const _tabs = [
    _TabData(
      category: MessageCategory.primary,
      label: 'Primary',
      iconPath: 'assets/icons/message_screen_icons/primary_message.svg',
    ),
    _TabData(
      category: MessageCategory.groups,
      label: 'Groups',
      iconPath: 'assets/icons/message_screen_icons/group_message.svg',
    ),
    _TabData(
      category: MessageCategory.unread,
      label: 'Unread',
      iconPath: 'assets/icons/message_screen_icons/unread.svg',
    ),
    _TabData(
      category: MessageCategory.requests,
      label: 'Requests',
      iconPath: 'assets/icons/message_screen_icons/stranger_message.svg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Labels grow up to 1.3x, which still fits the tile height.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Builder(builder: _buildTabs),
    );
  }

  Widget _buildTabs(BuildContext context) {
    return SizedBox(
      height: tileHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _tabs.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final tab = _tabs[index];
          return _CategoryTile(
            label: tab.label,
            iconPath: tab.iconPath,
            width: tileWidth,
            isSelected: tab.category == selected,
            onTap: () => onSelected(tab.category),
          );
        },
      ),
    );
  }
}

class _TabData {
  const _TabData({
    required this.category,
    required this.label,
    required this.iconPath,
  });

  final MessageCategory category;
  final String label;
  final String iconPath;
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.label,
    required this.iconPath,
    required this.width,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String iconPath;
  final double width;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          color: isSelected ? null : AppColors.white,
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment(-0.8, -0.94),
                  end: Alignment(0.8, 0.94),
                  colors: [
                    AppColors.primary,
                    AppColors.gmerger,
                    AppColors.primary2,
                  ],
                  stops: [0.25, 0.5, 0.75],
                )
              : null,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : AppColors.chipBorder.withValues(alpha: 0.7),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.white : AppColors.chipBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: SvgPicture.asset(iconPath, width: 18, height: 18),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isSelected ? AppColors.white : AppColors.black,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
