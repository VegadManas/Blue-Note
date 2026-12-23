/*
 Chooses the right tile for a NotificationItem based on its type. The screen
 only needs this one widget. onTap opens the notification, onActionTap is the
 button inside the tile (Accept, Follow Back or Reply).
*/
import 'package:bluenote/models/notification_item.dart';
import 'package:bluenote/screens/notification_screen/widgets/follow_notification_tile.dart';
import 'package:bluenote/screens/notification_screen/widgets/post_notification_tiles.dart';
import 'package:material_ui/material_ui.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.item,
    this.onTap,
    this.onActionTap,
  });

  final NotificationItem item;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    switch (item.type) {
      case NotificationType.followRequest:
      case NotificationType.follow:
        return FollowNotificationTile(
          item: item,
          onTap: onTap,
          onActionTap: onActionTap,
        );
      case NotificationType.comment:
        return CommentNotificationTile(
          item: item,
          onTap: onTap,
          onReplyTap: onActionTap,
        );
      case NotificationType.mention:
        return MentionNotificationTile(item: item, onTap: onTap);
      case NotificationType.repost:
        return RepostNotificationTile(item: item, onTap: onTap);
      case NotificationType.likesSaves:
        return LikesNotificationTile(item: item, onTap: onTap);
    }
  }
}
