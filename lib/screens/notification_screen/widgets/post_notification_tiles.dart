/*
 The four tiles that show a small post picture on the left:
 CommentNotificationTile -> name, time, comment bubble and a Reply button
 MentionNotificationTile -> "Mention" chip, time and the tagged message
 RepostNotificationTile  -> "Repost" chip, time and the reposted title
 LikesNotificationTile   -> "Likes & Saves" chip, time, text and liker avatars
 Each tile only reads the fields it needs from NotificationItem.
 All sizes are multiplied by NotificationScale (see notification_card.dart).
*/
import 'package:bluenote/models/notification_item.dart';
import 'package:bluenote/screens/notification_screen/widgets/notification_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:material_ui/material_ui.dart';

TextStyle _bodyStyle(double s) =>
    TextStyle(color: AppColors.black, fontSize: 14 * s, height: 1.35);

const _boldStyle = TextStyle(fontWeight: FontWeight.w700);

class CommentNotificationTile extends StatelessWidget {
  const CommentNotificationTile({
    super.key,
    required this.item,
    this.onTap,
    this.onReplyTap,
  });

  final NotificationItem item;
  final VoidCallback? onTap;

  final VoidCallback? onReplyTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return NotificationCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Thumbnail(path: item.thumbnailImage, width: 40 * s, height: 50 * s),
          SizedBox(width: 10 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 24 * s,
                      height: 24 * s,
                      child: ClipOval(child: AppImage(item.avatarImage ?? '')),
                    ),
                    SizedBox(width: 6 * s),
                    Expanded(
                      child: Text(
                        '${item.userName} commented',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.black,
                          fontSize: 15 * s,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: 6 * s),
                    _TimeText(item.timeAgo),
                  ],
                ),
                SizedBox(height: 6 * s),
                Row(
                  children: [
                    Flexible(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10 * s,
                          vertical: 6 * s,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.chipBackground,
                          borderRadius: BorderRadius.circular(14 * s),
                        ),
                        child: Text(
                          '\u201C${item.commentText ?? ''}\u201D',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: 11.5 * s,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8 * s),
                    GradientPillButton(
                      label: 'Reply',
                      onTap: onReplyTap,
                      height: 26 * s,
                      fontSize: 12 * s,
                      horizontalPadding: 12 * s,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MentionNotificationTile extends StatelessWidget {
  const MentionNotificationTile({super.key, required this.item, this.onTap});

  final NotificationItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return _PostTile(
      onTap: onTap,
      thumbnail: item.thumbnailImage,
      timeAgo: item.timeAgo,
      chip: const NotificationTypeChip(
        label: 'Mention',
        iconPath: NotificationIcons.mention,
        background: AppColors.chipBackground,
      ),
      body: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: item.userName, style: _boldStyle),
            const TextSpan(text: ' tagged '),
            TextSpan(
              text: item.mentionHandle ?? '',
              style: const TextStyle(
                color: AppColors.button,
                fontWeight: FontWeight.w600,
              ),
            ),
            TextSpan(text: ': \u201C${item.mentionText ?? ''}\u201D'),
          ],
        ),
        style: _bodyStyle(s),
      ),
    );
  }
}

class RepostNotificationTile extends StatelessWidget {
  const RepostNotificationTile({super.key, required this.item, this.onTap});

  final NotificationItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return _PostTile(
      onTap: onTap,
      thumbnail: item.thumbnailImage,
      timeAgo: item.timeAgo,
      chip: NotificationTypeChip(
        label: 'Repost',
        iconPath: NotificationIcons.repost,
        background: AppColors.accentBlue.withValues(alpha: 0.12),
      ),
      body: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: item.userName, style: _boldStyle),
            const TextSpan(text: ' reposted '),
            TextSpan(text: item.postTitle ?? '', style: _boldStyle),
            const TextSpan(text: ' to his profile'),
          ],
        ),
        style: _bodyStyle(s),
      ),
    );
  }
}

class LikesNotificationTile extends StatelessWidget {
  const LikesNotificationTile({super.key, required this.item, this.onTap});

  final NotificationItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);
    final avatars = item.likerAvatars;
    final avatarSize = 24 * s;
    final overlap = 16 * s;

    return _PostTile(
      onTap: onTap,
      thumbnail: item.thumbnailImage,
      thumbnailWidth: 64,
      thumbnailHeight: 78,
      timeAgo: item.timeAgo,
      chip: const NotificationTypeChip(
        label: 'Likes & Saves',
        icon: Icons.favorite,
        iconColor: AppColors.likePink,
        background: AppColors.chipBackground,
      ),
      body: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: item.userName, style: _boldStyle),
            const TextSpan(text: ' and '),
            TextSpan(text: '${item.otherCount} others', style: _boldStyle),
            const TextSpan(text: ' liked & saved '),
            TextSpan(text: item.postTitle ?? '', style: _boldStyle),
          ],
        ),
        style: _bodyStyle(s),
      ),
      footer: avatars.isEmpty
          ? null
          : SizedBox(
              height: avatarSize,
              width: avatarSize + (avatars.length - 1) * overlap,
              child: Stack(
                children: [
                  for (var i = 0; i < avatars.length; i++)
                    Positioned(
                      left: i * overlap,
                      child: Container(
                        width: avatarSize,
                        height: avatarSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.white,
                            width: 1.5,
                          ),
                        ),
                        child: ClipOval(child: AppImage(avatars[i])),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}

class _PostTile extends StatelessWidget {
  const _PostTile({
    required this.thumbnail,
    required this.timeAgo,
    required this.chip,
    required this.body,
    this.footer,
    this.thumbnailWidth = 40,
    this.thumbnailHeight = 50,
    this.onTap,
  });

  final String? thumbnail;
  final String timeAgo;
  final Widget chip;
  final Widget body;
  final Widget? footer;
  final double thumbnailWidth;
  final double thumbnailHeight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return NotificationCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Thumbnail(
            path: thumbnail,
            width: thumbnailWidth * s,
            height: thumbnailHeight * s,
          ),
          SizedBox(width: 10 * s),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: chip,
                      ),
                    ),
                    SizedBox(width: 6 * s),
                    _TimeText(timeAgo),
                  ],
                ),
                SizedBox(height: 6 * s),
                body,
                if (footer != null) ...[SizedBox(height: 8 * s), footer!],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.path,
    required this.width,
    required this.height,
  });

  final String? path;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: width,
        height: height,
        child: AppImage(path ?? ''),
      ),
    );
  }
}

class _TimeText extends StatelessWidget {
  const _TimeText(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final s = NotificationScale.of(context);

    return Text(
      text,
      style: TextStyle(
        color: AppColors.black,
        fontSize: 13 * s,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
