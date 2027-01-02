import 'package:bluenote/screens/chat_screen/widgets/chat_gradient.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Sticker and GIF bottom panel. It sits under the input bar, so the bar
/// and its selected icon stay visible while it is open.
class StickerGifPanel extends StatefulWidget {
  const StickerGifPanel({super.key, required this.onClose});

  final VoidCallback onClose;

  @override
  State<StickerGifPanel> createState() => _StickerGifPanelState();
}

class _StickerGifPanelState extends State<StickerGifPanel> {
  static const _height = 340.0;
  // Shorter while searching, so it fits above the keyboard.
  static const _searchHeight = 200.0;

  static const _stickerIcon = 'assets/icons/chat/sticker_icon.svg';
  // Path exactly as given. Add the file extension here if it has one.
  static const _gifIcon = 'assets/icons/chat/gif_icon';

  int _tab = 0; // 0: stickers, 1: GIFs
  bool _searching = false;
  double _drag = 0;

  Widget _handle() => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onVerticalDragStart: (_) => _drag = 0,
    onVerticalDragUpdate: (d) => _drag += d.delta.dy,
    onVerticalDragEnd: (d) {
      if (_drag > 40 || (d.primaryVelocity ?? 0) > 300) widget.onClose();
    },
    child: SizedBox(
      height: 20,
      child: Center(
        child: Container(
          width: 40,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.border,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    ),
  );

  Widget _search() => Padding(
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
    child: Focus(
      onFocusChange: (focused) => setState(() => _searching = focused),
      child: const SizedBox(
        height: 40,
        child: TextField(
          textInputAction: TextInputAction.search,
          textAlignVertical: TextAlignVertical.center,
          style: TextStyle(color: AppColors.black, fontSize: 14),
          decoration: InputDecoration(
            isDense: true,
            filled: true,
            fillColor: AppColors.chipBackground,
            contentPadding: EdgeInsets.zero,
            prefixIcon: Icon(Icons.search, size: 20, color: AppColors.hint),
            hintText: 'Search BlueNote stickers & GIFs',
            hintStyle: TextStyle(color: AppColors.hint, fontSize: 14),
            border: _searchBorder,
            enabledBorder: _searchBorder,
            focusedBorder: _searchBorder,
          ),
        ),
      ),
    ),
  );

  static const _searchBorder = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
    borderSide: BorderSide(color: AppColors.chipBorder),
  );

  Widget _tabButton(int index, String label, String asset) {
    final selected = _tab == index;
    final content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          asset,
          width: 20,
          height: 20,
          colorFilter: const ColorFilter.mode(AppColors.muted, BlendMode.srcIn),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(
            color: AppColors.muted,
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _tab = index),
        child: SizedBox(
          height: 52,
          child: selected ? ChatGradient(child: content) : content,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.lilac,
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SizedBox(
        height: _searching ? _searchHeight : _height,
        child: Column(
          children: [
            _handle(),
            _search(),
            Expanded(
              // Sticker grid and GIF grid go here later.
              child: _tab == 0
                  ? const Center(
                      child: ChatGradient(
                        child: Text(
                          'Gradient Sticker',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.expand(),
            ),
            const Divider(height: 1, color: AppColors.chipBorder),
            Row(
              children: [
                _tabButton(0, 'Stickers', _stickerIcon),
                _tabButton(1, 'GIFs', _gifIcon),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
