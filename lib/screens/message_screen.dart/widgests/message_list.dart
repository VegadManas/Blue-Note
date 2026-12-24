/*
 White rounded card that holds the rows for the selected category, with thin
 lines between them. It only lays out MessageTile widgets, so a new row style
 is changed in message_tile.dart. Shows a short text when the list is empty.
 Rows are built in a plain Column, which is fine for a few dozen messages.
 For a very long list this can later become a lazy ListView.
*/
import 'package:bluenote/screens/message_screen.dart/widgests/message_tile.dart';
import 'package:bluenote/models/message_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MessageList extends StatelessWidget {
  const MessageList({
    super.key,
    required this.items,
    this.onItemTap,
    this.emptyText = 'No messages here yet',
  });

  final List<MessageItem> items;
  final ValueChanged<MessageItem>? onItemTap;
  final String emptyText;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.only(top: 48),
        child: Center(
          child: Text(
            emptyText,
            style: const TextStyle(color: AppColors.muted, fontSize: 14),
          ),
        ),
      );
    }

    return Material(
      color: AppColors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.chipBorder.withValues(alpha: 0.6)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                color: AppColors.chipBorder.withValues(alpha: 0.5),
              ),
            MessageTile(item: items[i], onTap: () => onItemTap?.call(items[i])),
          ],
        ],
      ),
    );
  }
}
