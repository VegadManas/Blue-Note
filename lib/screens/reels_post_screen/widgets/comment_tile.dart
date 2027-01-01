import 'package:bluenote/models/post_comment.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

/// Avatar, name, text or picture, Reply, and the heart on the right.
class CommentTile extends StatelessWidget {
  const CommentTile({
    super.key,
    required this.comment,
    required this.onLike,
    required this.onReply,
  });

  final PostComment comment;
  final VoidCallback onLike;
  final VoidCallback onReply;

  static const _grey = TextStyle(color: AppColors.hint, fontSize: 12);

  // 15000 -> 15k
  String _format(int value) =>
      value >= 10000 ? '${(value / 1000).toStringAsFixed(0)}k' : '$value';

  @override
  Widget build(BuildContext context) {
    final likes = comment.likeCount + (comment.isLiked ? 1 : 0);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: 40,
              child: AppImage(comment.avatar),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comment.userName,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (comment.text != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    comment.text!,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
                if (comment.image != null) ...[
                  const SizedBox(height: 6),
                  SizedBox.square(
                    dimension: 114,
                    child: AppImage(comment.image!),
                  ),
                ],
                const SizedBox(height: 8),
                Wrap(
                  spacing: 16,
                  children: [
                    GestureDetector(
                      onTap: onReply,
                      child: const Text('Reply', style: _grey),
                    ),
                    if (comment.canTranslate)
                      const Text('See translation', style: _grey),
                  ],
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onLike,
            customBorder: const CircleBorder(),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                children: [
                  Icon(
                    comment.isLiked ? Icons.favorite : Icons.favorite_border,
                    size: 18,
                    color: comment.isLiked
                        ? AppColors.likePink
                        : AppColors.white,
                  ),
                  Text(_format(likes), style: _grey.copyWith(fontSize: 10)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
