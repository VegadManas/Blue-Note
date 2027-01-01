import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Which bottom bar to show.
enum ReelsPostBottomLayout { first, second, third }

class ReelsPostBottomSection extends StatelessWidget {
  const ReelsPostBottomSection({
    super.key,
    this.layout = ReelsPostBottomLayout.first,
    this.onTap,
  });

  final ReelsPostBottomLayout layout;
  final VoidCallback? onTap; // tap on the comment bar

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.storyBar,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 9, 16, 9),
          child: switch (layout) {
            ReelsPostBottomLayout.first => GestureDetector(
              onTap: onTap,
              child: _buildCommentBar(),
            ),
            ReelsPostBottomLayout.second => _buildPlaceholder('Layout 2'),
            ReelsPostBottomLayout.third => _buildPlaceholder('Layout 3'),
          },
        ),
      ),
    );
  }

  // Layout 1: looks like a text box. Typing happens in the comments sheet.
  Widget _buildCommentBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.white.withValues(alpha: 0.2)),
      ),
      child: const Row(
        children: [
          Icon(Icons.edit_outlined, size: 20, color: AppColors.white),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Say something...',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: AppColors.hint, fontSize: 14),
            ),
          ),
          Icon(Icons.alternate_email, size: 20, color: AppColors.white),
          SizedBox(width: 8),
          Icon(Icons.sentiment_satisfied_alt, size: 20, color: AppColors.white),
          SizedBox(width: 8),
          Icon(Icons.image_outlined, size: 20, color: AppColors.white),
        ],
      ),
    );
  }

  // TODO: build layouts 2 and 3.
  Widget _buildPlaceholder(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppColors.white, fontSize: 14),
      ),
    );
  }
}
