import 'package:bluenote/theme/app_colors.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Caption on the first line and hashtags on the next line.
/// Tap to read everything.
class ReelsPostCaption extends StatelessWidget {
  const ReelsPostCaption({
    super.key,
    required this.text,
    required this.hashtags,
  });

  final String text;
  final List<String> hashtags;

  static const Color _golden = Color(0xFFFFD700);

  @override
  Widget build(BuildContext context) {
    final shortTags = hashtags.take(2).join(' ');

    return GestureDetector(
      onTap: _openSheet,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.white, fontSize: 14),
          ),
          if (shortTags.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              shortTags,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: _golden,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _openSheet() {
    Get.bottomSheet<void>(
      _CaptionSheet(caption: text, tags: hashtags),
      isScrollControlled: true,
    );
  }
}

// The full caption and all hashtags.
class _CaptionSheet extends StatelessWidget {
  const _CaptionSheet({required this.caption, required this.tags});

  final String caption;
  final List<String> tags;

  static const Color _golden = Color(0xFFFFD700);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: double.infinity,
            maxHeight: MediaQuery.sizeOf(context).height * 0.5,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  caption,
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                if (tags.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final tag in tags)
                        Text(
                          tag,
                          style: const TextStyle(
                            color: _golden,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
