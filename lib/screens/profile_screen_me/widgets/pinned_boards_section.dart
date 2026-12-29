/*
 "Pinned Boards" block. With no boards (new user) it shows the grey
 "Create Board" card and a grey "All boards". With boards it shows a sideways
 list of board cards (a big picture, a small picture beside it, the title and
 the pin count) and a purple "All boards". cardWidth is the one value to
 change to make the cards wider or narrower, their height follows the width.
*/
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/create_bord_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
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
  Widget build(BuildContext context) {
    // Text here follows the phone setting, up to 1.3x.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: LayoutBuilder(builder: _buildSection),
    );
  }

  Widget _buildSection(BuildContext context, BoxConstraints constraints) {
    final hasBoards = boards.isNotEmpty;
    // Wide screens: three cards share the row (16 side padding, two 12 gaps).
    final effectiveWidth = constraints.maxWidth >= 600
        ? (constraints.maxWidth - 56) / 3
        : cardWidth;
    final cardHeight = effectiveWidth * 96 / 174;
    // 0 for small and default text.
    final extraHeight =
        (MediaQuery.textScalerOf(context).scale(14) - 14).clamp(0.0, 8.0) * 3;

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
                    color: AppColors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                GestureDetector(
                  onTap:
                      onAllBoardsTap ?? () => Get.toNamed(AppRoutes.allboard),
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
              height: cardHeight + 52 + extraHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: boards.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) => _BoardCard(
                  board: boards[index],
                  width: effectiveWidth,
                  height: cardHeight,
                  onTap: () => onBoardTap?.call(boards[index]),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CreateBoardCard(
                width: effectiveWidth,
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
                child: _BoardMosaic(images: board.imagePaths),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              board.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.black,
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

class _BoardMosaic extends StatelessWidget {
  const _BoardMosaic({required this.images});

  final List<String> images;

  static const double _gap = 2;

  Widget _tile(int index) => index < images.length
      ? SizedBox.expand(child: AppImage(images[index]))
      : const ColoredBox(color: AppColors.pin_chip_back);

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const ColoredBox(color: AppColors.muted);
    if (images.length == 1) return _tile(0);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(flex: 2, child: _tile(0)),
        const SizedBox(width: _gap),
        Expanded(
          child: images.length == 2
              ? _tile(1)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _tile(1)),
                    const SizedBox(height: _gap),
                    Expanded(child: _tile(2)),
                  ],
                ),
        ),
      ],
    );
  }
}
