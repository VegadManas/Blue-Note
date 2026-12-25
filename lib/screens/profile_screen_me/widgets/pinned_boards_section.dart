/*
 "Pinned Boards" block. With no boards (new user) it shows the grey
 "Create Board" card and a grey "All boards". With boards it shows a sideways
 list of board cards (a big picture, a small picture beside it, the title and
 the pin count) and a purple "All boards". cardWidth is the one value to
 change to make the cards wider or narrower, their height follows the width.
*/
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class PinnedBoardsSection extends StatelessWidget {
  const PinnedBoardsSection({
    super.key,
    this.boards = const [],
    this.cardWidth = 174,
    this.onCreateTap,
    this.onAllBoardsTap,
    this.onBoardTap,
  });

  final List<PinnedBoard> boards;
  final double cardWidth;
  final VoidCallback? onCreateTap;
  final VoidCallback? onAllBoardsTap;
  final ValueChanged<PinnedBoard>? onBoardTap;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _buildSection);

  Widget _buildSection(BuildContext context, BoxConstraints constraints) {
    final hasBoards = boards.isNotEmpty;
    // Wide screens: three cards share the row (16 side padding, two 12 gaps).
    final cardWidth = constraints.maxWidth >= 600
        ? (constraints.maxWidth - 56) / 3
        : this.cardWidth;
    final cardHeight = cardWidth * 96 / 174;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Pinned Boards',
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap: onAllBoardsTap,
                  child: Text(
                    'All boards',
                    style: TextStyle(
                      color: hasBoards ? AppColors.button : AppColors.hint,
                      fontSize: 14,
                      fontWeight: hasBoards ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (hasBoards)
            SizedBox(
              height: cardHeight + 52,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: boards.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) => _BoardCard(
                  board: boards[index],
                  width: cardWidth,
                  height: cardHeight,
                  onTap: () => onBoardTap?.call(boards[index]),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _CreateBoardCard(
                width: cardWidth,
                height: cardHeight,
                onTap: onCreateTap,
              ),
            ),
        ],
      ),
    );
  }
}

class _BoardCard extends StatelessWidget {
  const _BoardCard({
    required this.board,
    required this.width,
    required this.height,
    required this.onTap,
  });

  final PinnedBoard board;
  final double width;
  final double height;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final images = board.imagePaths;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                width: width,
                height: height,
                child: _BoardMosaic(images: images),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              board.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '${board.pinCount} Pins',
              style: const TextStyle(color: AppColors.muted, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateBoardCard extends StatelessWidget {
  const _CreateBoardCard({
    required this.width,
    required this.height,
    this.onTap,
  });

  final double width;
  final double height;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final lineX = width * 0.66;

    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: width,
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: AppColors.pin_bords_empty,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            children: [
              Positioned(
                left: lineX,
                top: 0,
                bottom: 0,
                child: Container(width: 2, color: AppColors.white),
              ),
              Positioned(
                left: lineX,
                right: 0,
                top: height * 0.8,
                child: Container(height: 2, color: AppColors.white),
              ),
              Center(
                child: ShaderMask(
                  shaderCallback: ((bounds) {
                    return const LinearGradient(
                      colors: [AppColors.primary, AppColors.primary2],
                    ).createShader(bounds);
                  }),
                  child: const Text(
                    'Create Board',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BoardMosaic extends StatelessWidget {
  const _BoardMosaic({required this.images});

  final List<String> images;

  static const double _gap = 2;

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const ColoredBox(color: AppColors.muted);
    if (images.length == 1) return SizedBox.expand(child: AppImage(images[0]));

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 2, child: SizedBox.expand(child: AppImage(images[0]))),
        const SizedBox(width: _gap),
        Expanded(
          child: images.length == 2
              ? SizedBox.expand(child: AppImage(images[1]))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: SizedBox.expand(child: AppImage(images[1])),
                    ),
                    const SizedBox(height: _gap),
                    Expanded(
                      child: SizedBox.expand(child: AppImage(images[2])),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
