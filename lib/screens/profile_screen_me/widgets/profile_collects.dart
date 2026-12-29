/*
 Pieces of the Collects tab.
 ProfileSectionTitle      -> a small bold title with a purple action on the
                             right ("See all", "Manage")
 ProfileCollectionsSection-> the "Collections" title and a sideways row of
                             small grey cards (picture and name)
 The photos and videos below them use ProfileMediaGrid.
*/
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_gradient.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ProfileSectionTitle extends StatelessWidget {
  const ProfileSectionTitle({
    super.key,
    required this.title,
    required this.actionLabel,
    this.onActionTap,
  });

  final String title;
  final String actionLabel;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              actionLabel,
              style: const TextStyle(
                color: AppColors.button,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileCollectionsSection extends StatelessWidget {
  const ProfileCollectionsSection({
    super.key,
    required this.collections,
    this.onSeeAllTap,
    this.onCollectionTap,
  });

  final List<CollectionItem> collections;
  final VoidCallback? onSeeAllTap;
  final ValueChanged<CollectionItem>? onCollectionTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProfileSectionTitle(
          title: 'Collections',
          actionLabel: 'See all',
          onActionTap: () {
            Get.toNamed(AppRoutes.allcollection);
          },
        ),
        SizedBox(
          height: 56,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: collections.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) => _CollectionCard(
              item: collections[index],
              onTap: () => onCollectionTap?.call(collections[index]),
            ),
          ),
        ),
        const SizedBox(height: 6),
      ],
    );
  }
}

class _CollectionCard extends StatelessWidget {
  const _CollectionCard({required this.item, required this.onTap});

  final CollectionItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // The outer box draws the 1 px gradient border.
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, AppColors.primary2],
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(4, 4, 14, 4),
          decoration: BoxDecoration(
            gradient: collectionGradient(),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: AppImage(item.imagePath),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                item.title,
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
