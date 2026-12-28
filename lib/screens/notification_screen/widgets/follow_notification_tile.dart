/*
 Tile for follow request and "started following you". Both look the same,
 only the title text and the button change:
 followRequest -> "<name> Follow Request" with a solid "Accept" button
 follow        -> "<name> started following you" with a gradient "Follow Back"
 The subtitle is "<timeAgo> · <detail>" (detail is mutuals or a city).
 All sizes are multiplied by NotificationScale (see notification_card.dart).
*/
import 'package:bluenote/models/notification_item.dart';
import 'package:bluenote/screens/notification_screen/widgets/notification_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class FollowNotificationTile extends StatelessWidget {
  const FollowNotificationTile({
    super.key,
    required this.item,
    this.onTap,
    this.onActionTap,
  });

  final NotificationItem item;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;

  bool get _isRequest => item.type == NotificationType.followRequest;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);
    final title = _isRequest
        ? '${item.userName} Follow Request'
        : '${item.userName} started following you';
    final subtitle = item.detail == null
        ? item.timeAgo
        : '${item.timeAgo} \u00B7 ${item.detail}';

    return NotificationCard(
      onTap: onTap,
      child: Row(
        children: [
          SizedBox(
            width: 48 * s,
            height: 48 * s,
            child: ClipOval(child: AppImage(item.avatarImage ?? '')),
          ),
          SizedBox(width: 12 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: AppColors.black,
                    fontSize: 15 * s,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 2 * s),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColors.muted, fontSize: 13 * s),
                ),
              ],
            ),
          ),
          SizedBox(width: 8 * s),
          NotificationActionButton(
            label: _isRequest ? 'Accept' : 'Follow Back',
            style: _isRequest
                ? NotificationActionStyle.solid
                : NotificationActionStyle.gradient,
            onTap: onActionTap,
          ),
        ],
      ),
    );
  }
}
