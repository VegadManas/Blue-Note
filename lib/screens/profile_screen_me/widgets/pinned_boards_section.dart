/*
 "Pinned Boards" block: title row with "All boards" and the grey
 "Create Board" card. Only the empty state (the Create Board card) exists for
 now. Real boards can be added next to it later. cardWidth is the one value to
 change to make the card wider or narrower, its height follows the width.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class PinnedBoardsSection extends StatelessWidget {
  const PinnedBoardsSection({
    super.key,
    this.cardWidth = 174,
    this.onCreateTap,
    this.onAllBoardsTap,
  });

  final double cardWidth;
  final VoidCallback? onCreateTap;
  final VoidCallback? onAllBoardsTap;

  @override
  Widget build(BuildContext context) {
    final cardHeight = cardWidth * 96 / 174;
    final lineX = cardWidth * 0.66;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                child: const Text(
                  'All boards',
                  style: TextStyle(color: AppColors.hint, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onCreateTap,
            child: Container(
              width: cardWidth,
              height: cardHeight,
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
                    top: cardHeight * 0.8,
                    child: Container(height: 2, color: AppColors.white),
                  ),
                  Center(
                    child: ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [AppColors.primary, AppColors.primary2],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ).createShader(bounds),
                      child: const Text(
                        'Create Board',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
