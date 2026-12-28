import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/board_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';

class BoardCard extends StatelessWidget {
  final Board board;
  const BoardCard({super.key, required this.board});

  // Shows a grey block when the board has no image at this position.
  Widget _image(int i) => i < board.images.length
      ? AppImage(board.images[i])
      : const ColoredBox(color: AppColors.muted);

  Widget _badge(IconData icon) => CircleAvatar(
    radius: 13,
    backgroundColor: AppColors.black.withValues(alpha: 0.55),
    child: Icon(icon, size: 15, color: AppColors.white),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(flex: 2, child: _image(0)),
                    const SizedBox(width: 2),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 6, child: _image(1)),
                          const SizedBox(height: 2),
                          Expanded(child: _image(2)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (board.isPinned)
                  Positioned(
                    top: 6,
                    left: 6,
                    child: _badge(Icons.push_pin_outlined),
                  ),
                if (board.isPrivate)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: _badge(Icons.lock_outline),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          board.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
      ],
    );
  }
}
