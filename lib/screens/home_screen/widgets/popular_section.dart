/*
 "Popular on BlueNote" block: a title row with "See all" and a horizontal
 list of creator cards. The list scrolls sideways, so more cards simply run
 off the right edge like the stories row. Change cardWidth to make the cards
 wider or narrower. The parent passes the data and the callbacks.
*/
import 'package:bluenote/models/suggested_creator.dart';
import 'package:bluenote/screens/home_screen/widgets/section_menu_button.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/follow_button.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class PopularSection extends StatelessWidget {
  const PopularSection({
    super.key,
    required this.creators,
    this.title = 'Popular on BlueNote',
    this.cardWidth = 144,
    this.onSeeAllTap,
    this.onFollowTap,
    this.onDismiss,
    this.onHideAll,
    this.onProfileTap,
  });

  final List<SuggestedCreator> creators;
  final String title;
  final double cardWidth;
  final VoidCallback? onSeeAllTap;
  final ValueChanged<SuggestedCreator>? onFollowTap;
  final ValueChanged<SuggestedCreator>? onProfileTap;
  final ValueChanged<SuggestedCreator>? onDismiss;
  final VoidCallback? onHideAll;

  static const double _cardHeight = 190;

  @override
  Widget build(BuildContext context) {
    // Text in this block follows the phone setting, up to 1.3x.
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    // 0 for small and default text. The card grows only for bigger text.
    final extraHeight = (scaler.scale(14) - 14).clamp(0.0, 14.0) * 3;

    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          color: AppColors.offWhite,
          border: Border.symmetric(
            horizontal: BorderSide(color: AppColors.chipBackground, width: 2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  // Wraps to a second line instead of overflowing.
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: onSeeAllTap,
                    child: const Text(
                      'See all',
                      style: TextStyle(
                        color: AppColors.button,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  SectionMenuButton(onHideAll: onHideAll),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: _cardHeight + extraHeight,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: creators.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) => _CreatorCard(
                  creator: creators[index],
                  width: cardWidth,
                  onFollowTap: () => onFollowTap?.call(creators[index]),
                  onDismiss: () => onDismiss?.call(creators[index]),
                  onProfileTap: () => onProfileTap?.call(creators[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CreatorCard extends StatefulWidget {
  const _CreatorCard({
    required this.creator,
    required this.width,
    required this.onFollowTap,
    required this.onDismiss,
    required this.onProfileTap,
  });

  final SuggestedCreator creator;
  final double width;
  final VoidCallback onFollowTap;
  final VoidCallback onDismiss;
  final VoidCallback onProfileTap;

  @override
  State<_CreatorCard> createState() => _CreatorCardState();
}

class _CreatorCardState extends State<_CreatorCard> {
  bool _isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final creator = widget.creator;

    return Container(
      width: widget.width,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.chipBorder.withValues(alpha: 0.5)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            children: [
              // Profile area: tapping opens the creator's profile.
              GestureDetector(
                onTap: widget.onProfileTap,
                behavior: HitTestBehavior.opaque,
                child: Column(
                  children: [
                    const SizedBox(height: 4),
                    Container(
                      width: 64,
                      height: 64,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: creator.hasStory
                            ? const LinearGradient(
                                colors: [AppColors.primary, AppColors.primary2],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                        color: creator.hasStory ? null : AppColors.chipBorder,
                      ),
                      child: ClipOval(child: AppImage(creator.profileImage)),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            creator.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (creator.isVerified) ...[
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.verified,
                            size: 16,
                            color: AppColors.link,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      creator.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Follow / Following button.
              FollowButton(
                isFollowing: _isFollowing,
                onTap: () {
                  setState(() {
                    _isFollowing = !_isFollowing;
                  });

                  widget.onFollowTap();
                },
                height: 34,
                fontSize: 14,
              ),
            ],
          ),

          // Dismiss button remains independent.
          Positioned(
            top: 0,
            right: 0,
            child: GestureDetector(
              onTap: widget.onDismiss,
              behavior: HitTestBehavior.opaque,
              child: const Icon(Icons.close, size: 18, color: AppColors.black),
            ),
          ),
        ],
      ),
    );
  }
}
