/*
 ONE reusable row for every conversation (DM, group, request). Change this
 file only to restyle all rows. Everything it shows comes from MessageItem:
 avatar    -> the picture from MessageItem.avatarImage
 name      -> bold, one line
 message   -> up to two lines
 time      -> top right
 trailing  -> a purple unread badge, or a chevron, or nothing
 maxBadge  -> counts from this number up are shown as "4+" (default 4)
*/
import 'package:bluenote/models/message_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class MessageTile extends StatelessWidget {
  const MessageTile({
    super.key,
    required this.item,
    this.onTap,
    this.maxBadge = 4,
  });

  final MessageItem item;
  final VoidCallback? onTap;
  final int maxBadge;

  @override
  Widget build(BuildContext context) {
    // Text in the row follows the phone setting, up to 1.3x.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              SizedBox(
                width: 48,
                height: 48,
                child: ClipOval(child: AppImage(item.avatarImage)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.lastMessage,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 13.5,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    item.time,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  _buildTrailing(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrailing() {
    if (item.isUnread) {
      final text = item.unreadCount >= maxBadge
          ? '$maxBadge+'
          : '${item.unreadCount}';
      return Container(
        // At least 22 x 22, and grows for large text.
        constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.button,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }
    if (item.showChevron) {
      return const Icon(Icons.chevron_right, size: 20, color: AppColors.black);
    }
    return const SizedBox(height: 22);
  }
}
