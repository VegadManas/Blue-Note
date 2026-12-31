/*
 The second tab of Story Insights (people icon): who reacted to the story.
 Takes ONE list of users and splits it by their flags:
   Comments      -> isCommented (heart on avatar if also liked)
   Story replies -> isStoryReplied (purple ring, heart if also liked)
   Likes         -> isLiked only (no comment and no reply)
 A section with no users is not shown. Every tap has an optional callback,
 which is where an API call can be attached later.
*/

import 'package:bluenote/models/story_insights.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class ActivityTab extends StatelessWidget {
  const ActivityTab({
    super.key,
    this.users = const [],
    this.onBoostTap,
    this.onSeeAllCommentsTap,
    this.onReplyTap,
    this.onMoreTap,
    this.onSendTap,
  });

  final List<StoryActivityItem> users;
  final VoidCallback? onBoostTap;
  final VoidCallback? onSeeAllCommentsTap;
  final ValueChanged<StoryActivityItem>? onReplyTap;
  final ValueChanged<StoryActivityItem>? onMoreTap;
  final ValueChanged<StoryActivityItem>? onSendTap;

  @override
  Widget build(BuildContext context) {
    final comments = users.where((u) => u.isCommented).toList();
    final replies = users.where((u) => u.isStoryReplied).toList();
    final likes = users
        .where((u) => u.isLiked && !u.isCommented && !u.isStoryReplied)
        .toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _BoostCard(onTap: onBoostTap),

        if (comments.isNotEmpty) ...[
          _SectionTitle(
            'Comments',
            action: 'See all',
            onTap: onSeeAllCommentsTap,
          ),
          _ListCard(
            children: [
              for (final item in comments)
                _CommentRow(
                  item: item,
                  onReplyTap: () => onReplyTap?.call(item),
                  onMoreTap: () => onMoreTap?.call(item),
                ),
            ],
          ),
        ],

        if (replies.isNotEmpty) ...[
          const _SectionTitle('Story replies'),
          _ListCard(
            children: [
              for (final item in replies)
                _PersonRow(
                  item: item,
                  line1: item.username,
                  line2: item.replyText,
                  twoLines: true,
                  ring: true,
                  heartBadge: item.isLiked,
                  onMoreTap: () => onMoreTap?.call(item),
                  onSendTap: () => onSendTap?.call(item),
                ),
            ],
          ),
        ],

        if (likes.isNotEmpty) ...[
          const _SectionTitle('Likes'),
          _ListCard(
            children: [
              for (final item in likes)
                _PersonRow(
                  item: item,
                  line1: item.username,
                  line2: item.fullName,
                  heartBadge: true,
                  onMoreTap: () => onMoreTap?.call(item),
                  onSendTap: () => onSendTap?.call(item),
                ),
            ],
          ),
        ],

        const SizedBox(height: 16),
      ],
    );
  }
}

class _BoostCard extends StatelessWidget {
  const _BoostCard({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _ListCard(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.chipBackground,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.trending_up, size: 20),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'Boost this story',
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.black),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.action, this.onTap});

  final String title;
  final String? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (action != null)
            GestureDetector(
              onTap: onTap,
              child: Text(
                action!,
                style: const TextStyle(
                  color: AppColors.button,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ListCard extends StatelessWidget {
  const _ListCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.chipBorder.withValues(alpha: 0.6)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                color: AppColors.chipBorder.withValues(alpha: 0.7),
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _CommentRow extends StatelessWidget {
  const _CommentRow({
    required this.item,
    required this.onReplyTap,
    required this.onMoreTap,
  });

  final StoryActivityItem item;
  final VoidCallback onReplyTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _Avatar(image: item.avatarImage, heartBadge: item.isLiked),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: item.username,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                    children: [
                      TextSpan(
                        text: '  ${item.commentTime}',
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.commentText,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onMoreTap,
            child: const Icon(Icons.more_vert, size: 20),
          ),
          const SizedBox(width: 10),
          GradientPillButton(label: "Reply"),
        ],
      ),
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.item,
    required this.line1,
    required this.line2,
    required this.onMoreTap,
    required this.onSendTap,
    this.twoLines = false,
    this.ring = false,
    this.heartBadge = false,
  });

  final StoryActivityItem item;
  final String line1;
  final String line2;
  final VoidCallback onMoreTap;
  final VoidCallback onSendTap;
  final bool twoLines;
  final bool ring;
  final bool heartBadge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          _Avatar(image: item.avatarImage, ring: ring, heartBadge: heartBadge),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  line1,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  line2,
                  maxLines: twoLines ? 2 : 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onMoreTap,
            child: const Icon(Icons.more_vert, size: 20),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: onSendTap,
            child: SvgPicture.asset(
              'assets/icons/share.svg',
              width: 22,
              height: 22,
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.image,
    this.ring = false,
    this.heartBadge = false,
  });

  final String image;
  final bool ring;
  final bool heartBadge;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      height: 52,
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: ring
                    ? Border.all(color: AppColors.button, width: 2)
                    : null,
              ),
              child: ClipOval(child: AppImage(image)),
            ),
          ),
          if (heartBadge)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.button,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 1.5),
                ),
                child: const Icon(
                  Icons.favorite,
                  size: 11,
                  color: AppColors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
