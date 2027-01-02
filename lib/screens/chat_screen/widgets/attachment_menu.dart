import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

enum ChatAttachment {
  saved('Saved', 'assets/icons/chat/save_icon.svg'),
  location('Location', 'assets/icons/chat/location_icon.svg'),
  draw('Draw', 'assets/icons/chat/draw_icon.svg');

  const ChatAttachment(this.label, this.asset);

  final String label;
  final String asset;
}

/// Small menu that opens just above the widget owning [anchor].
Future<ChatAttachment?> showAttachmentMenu(BuildContext anchor) {
  const width = 160.0;
  const itemHeight = 44.0;

  final height = ChatAttachment.values.length * itemHeight + 16;

  final button = anchor.findRenderObject() as RenderBox;
  final overlay =
      Navigator.of(anchor).overlay!.context.findRenderObject() as RenderBox;

  final corner = button.localToGlobal(
    Offset(button.size.width, 0),
    ancestor: overlay,
  );

  return showMenu<ChatAttachment>(
    context: anchor,
    requestFocus: false,
    color: AppColors.lilac,
    constraints: const BoxConstraints.tightFor(width: width),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: AppColors.chipBorder),
    ),
    position: RelativeRect.fromLTRB(
      corner.dx - width,
      corner.dy - height - 8,
      overlay.size.width - corner.dx,
      0,
    ),
    items: [
      for (final option in ChatAttachment.values)
        PopupMenuItem(
          value: option,
          height: itemHeight,
          child: Row(
            children: [
              SvgPicture.asset(option.asset, width: 20, height: 20),
              const SizedBox(width: 12),
              Text(
                option.label,
                style: const TextStyle(color: AppColors.chipText, fontSize: 14),
              ),
            ],
          ),
        ),
    ],
  );
}
