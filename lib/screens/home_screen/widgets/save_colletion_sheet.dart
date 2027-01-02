/*
 "Add to collection" bottom sheet, opened by the star on a post. "Collected"
 is the default private folder. The rows below it come from allCollections,
 the same list the All Collections screen uses. Tap outside to close.
*/

import 'package:bluenote/models/collection.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_gradient.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/colletion_data.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Id of the default folder, where everything is saved first.
const defaultCollectionId = 'collected';

// UI only: shared folder.
const _sharedId = 'shared';
const _sharedName = 'Something we save';
const _sharedImage = 'assets/images/posts/post_3.jpg';

/// isRemoving: true when the post is already saved. Tapping its selected
/// folder then removes it. Tapping any other folder saves it there.
Future<void> showSaveCollectionSheet({
  required String postImage,
  required String selectedId,
  required ValueChanged<String> onSelected,
  bool isRemoving = false,
}) {
  return Get.bottomSheet<void>(
    _SaveCollectionSheet(
      postImage: postImage,
      selectedId: selectedId,
      onSelected: onSelected,
      isRemoving: isRemoving,
    ),
    isScrollControlled: true,
    enterBottomSheetDuration: const Duration(milliseconds: 250),
    exitBottomSheetDuration: const Duration(milliseconds: 200),
  );
}

class _SaveCollectionSheet extends StatefulWidget {
  const _SaveCollectionSheet({
    required this.postImage,
    required this.selectedId,
    required this.onSelected,
    required this.isRemoving,
  });

  final String postImage;
  final String selectedId;
  final ValueChanged<String> onSelected;
  final bool isRemoving;

  @override
  State<_SaveCollectionSheet> createState() => _SaveCollectionSheetState();
}

class _SaveCollectionSheetState extends State<_SaveCollectionSheet> {
  late final String _selectedId = widget.selectedId;

  void _select(String id, String name, String image) {
    // Removed only when a saved post's own folder is tapped again.
    final removing = widget.isRemoving && id == _selectedId;

    // Responsive snackbar width. Read before the sheet closes.
    final screenWidth = MediaQuery.sizeOf(context).width;

    final snackbarWidth = screenWidth >= 600
        ? screenWidth * 0.5
        : screenWidth * 0.8;

    final horizontalMargin = (screenWidth - snackbarWidth) / 2;

    widget.onSelected(id);
    Navigator.of(context).pop();

    final message = removing ? 'Removed from $name' : 'Saved to $name';

    Get.closeCurrentSnackbar();

    Get.showSnackbar(
      GetSnackBar(
        messageText: Container(
          width: snackbarWidth,
          decoration: BoxDecoration(
            gradient: snackbarGradient(),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox.square(
                  dimension: 38,
                  child: image.isEmpty
                      ? const ColoredBox(color: AppColors.muted)
                      : AppImage(image),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        duration: const Duration(milliseconds: 1500),
        backgroundColor: Colors.transparent,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.symmetric(
          horizontal: horizontalMargin,
          vertical: 16,
        ),
        padding: EdgeInsets.zero,
        borderRadius: 12,
        boxShadows: [],
      ),
    );
  }

  Future<void> _newCollection() async {
    final result = await Get.toNamed(AppRoutes.createcollection);

    if (!mounted || result is! Collection) return;

    allCollections.insert(0, result);
    _select(result.id, result.name, result.imagePath);
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.6,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Container(width: 36, height: 1.5, color: AppColors.black),
              _buildTitle(),

              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 12),
                  children: [
                    _buildRow(
                      id: defaultCollectionId,
                      name: 'Collected',
                      image: widget.postImage,
                      subtitle: _buildDefaultSubtitle(),
                    ),

                    for (final collection in allCollections)
                      _buildRow(
                        id: collection.id,
                        name: collection.name,
                        image: collection.imagePath,
                      ),

                    _buildRow(
                      id: _sharedId,
                      name: _sharedName,
                      image: _sharedImage,
                      subtitle: _buildSharedSubtitle(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 12, 4),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Add to collection',
              style: TextStyle(
                color: AppColors.black,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: _newCollection,
            style: TextButton.styleFrom(foregroundColor: AppColors.button),
            child: const Text('New collection'),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultSubtitle() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          'Private',
          style: TextStyle(
            color: AppColors.black,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 6),
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.allcollection),
          child: const Text(
            'View All',
            style: TextStyle(
              color: AppColors.button,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSharedSubtitle() {
    return const Row(
      children: [
        ClipOval(
          child: SizedBox.square(
            dimension: 14,
            child: AppImage('assets/images/profiles/profile_1.jpg'),
          ),
        ),
        SizedBox(width: 4),
        Flexible(
          child: Text(
            'with Linnea',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: AppColors.muted, fontSize: 11),
          ),
        ),
      ],
    );
  }

  Widget _buildRow({
    required String id,
    required String name,
    required String image,
    Widget? subtitle,
  }) {
    return InkWell(
      onTap: () => _select(id, name, image),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox.square(
                dimension: 46,
                child: image.isEmpty
                    ? const ColoredBox(color: AppColors.muted)
                    : AppImage(image),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  ?subtitle,
                ],
              ),
            ),
            const SizedBox(width: 10),
            Icon(
              id == _selectedId
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 22,
              color: AppColors.black,
            ),
          ],
        ),
      ),
    );
  }
}

/// Shown when a saved post is removed with the star.
void showRemovedSnackbar({
  required String postImage,
  required String collectionId,
}) {
  final collection = allCollections.firstWhereOrNull(
    (item) => item.id == collectionId,
  );

  final name = switch (collectionId) {
    defaultCollectionId => 'Collected',
    'shared' => 'Something we save',
    _ => collection?.name ?? 'collection',
  };

  final image = switch (collectionId) {
    defaultCollectionId => postImage,
    'shared' => 'assets/images/posts/post_3.jpg',
    _ => collection?.imagePath ?? '',
  };

  final width = Get.width >= 600 ? Get.width * 0.5 : Get.width * 0.8;

  Get.closeCurrentSnackbar();
  Get.showSnackbar(
    GetSnackBar(
      messageText: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: snackbarGradient(),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox.square(
                dimension: 38,
                child: image.isEmpty
                    ? const ColoredBox(color: AppColors.muted)
                    : AppImage(image),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Removed from $name',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
      duration: const Duration(milliseconds: 1500),
      backgroundColor: Colors.transparent,
      margin: EdgeInsets.symmetric(
        horizontal: (Get.width - width) / 2,
        vertical: 16,
      ),
      padding: EdgeInsets.zero,
    ),
  );
}
