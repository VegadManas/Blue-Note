import 'package:bluenote/screens/profile_screen_me/widgets/colletion_data.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/collection.dart';
import 'package:bluenote/models/collection_media.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/home_screen.dart'
    show homePosts, homeVideos;
import 'package:bluenote/screens/profile_screen_me/widgets/collection_gradient.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_media_dump.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_tile.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/search_field.dart';
import 'package:bluenote/screens/reels_post_screen/post_mapping.dart';
import 'package:bluenote/theme/app_colors.dart';

const _dir = 'assets/images/posts';

CollectionMedia _mockMedia(String id, String file, CollectionMediaType type) =>
    CollectionMedia(id: id, imagePath: '$_dir/$file.jpg', type: type);

// Opens the detail screen on the tapped saved item.
void _openCollected(List<CollectionMedia> media, CollectionMedia item) {
  final index = media.indexWhere((m) => m.id == item.id);
  if (index < 0) return;

  Get.toNamed(
    AppRoutes.reelspost,
    arguments: {
      'posts': postsFromCollection(media, posts: homePosts, videos: homeVideos),
      'index': index,
    },
  );
}

class AllCollectionsScreen extends StatefulWidget {
  const AllCollectionsScreen({super.key});

  @override
  State<AllCollectionsScreen> createState() => _AllCollectionsScreenState();
}

class _AllCollectionsScreenState extends State<AllCollectionsScreen> {
  final _search = TextEditingController();

  // Opens and closes the "Collected" section.
  final _sheet = DraggableScrollableController();
  // Desktop needs its own controller because a controller can attach to only one sheet.
  final _desktopSheet = DraggableScrollableController();

  // Shared with the save sheet on the home screen.
  final _collections = allCollections;

  // Mock saved media.
  // Later this will hold what the user saved with the star.
  final _media = <CollectionMedia>[
    _mockMedia('s1', 'post_17', CollectionMediaType.screenshot),
    _mockMedia('s2', 'post_18', CollectionMediaType.screenshot),
    _mockMedia('s3', 'post_17', CollectionMediaType.screenshot),
    _mockMedia('s4', 'post_18', CollectionMediaType.screenshot),
    _mockMedia('v1', 'video1', CollectionMediaType.video),
    _mockMedia('v2', 'video2', CollectionMediaType.video),
    _mockMedia('v3', 'video3', CollectionMediaType.video),
    _mockMedia('v4', 'video4', CollectionMediaType.video),
    _mockMedia('p1', 'post_1', CollectionMediaType.photo),
    _mockMedia('p2', 'post_3', CollectionMediaType.photo),
    _mockMedia('p3', 'post_5', CollectionMediaType.photo),
    _mockMedia('p4', 'post_12', CollectionMediaType.photo),
  ];

  @override
  void dispose() {
    _search.dispose();
    _sheet.dispose();
    _desktopSheet.dispose();
    super.dispose();
  }

  Future<void> _openCreate() async {
    final result = await Get.toNamed(AppRoutes.createcollection);
    if (!mounted || result is! Collection) return;
    setState(() => _collections.insert(0, result));
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;
    final visible = _collections.where((c) => c.matches(_search.text)).toList();

    // Hide the bottom section while typing in search.
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    // Height of the "Collected" bar. It grows a little with large fonts.
    final barHeight =
        62 +
        (MediaQuery.textScalerOf(context).scale(16) - 16).clamp(0.0, 20.0) *
            1.5;

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: 'Collections',
              height: 56,
              titleSize: 18,
              titleColor: AppColors.black,
              titleWeight: FontWeight.w600,
              backgroundColor: AppColors.white,
              leading: IconButton(
                onPressed: Get.back,
                icon: const Icon(Icons.arrow_back, color: AppColors.black),
              ),
              showActions: false,
              showActionButton: false,
              padding: EdgeInsets.zero,
            ),

            Expanded(
              child: isDesktop
                  ? _DesktopBody(
                      search: _search,
                      visible: visible,
                      media: _media,
                      controller: _desktopSheet,
                      barHeight: barHeight,
                      keyboardOpen: keyboardOpen,
                      onCreateTap: _openCreate,
                      onSearchChanged: () => setState(() {}),
                    )
                  : LayoutBuilder(
                      builder: (context, constraints) {
                        // Sheet sizes are fractions of the space below
                        // the app header.
                        final closedSize = (barHeight / constraints.maxHeight)
                            .clamp(0.0, 1.0);

                        return Stack(
                          children: [
                            Column(
                              children: [
                                // Create collection card.
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    24,
                                    16,
                                    24,
                                    0,
                                  ),
                                  child: _CreateCollectionCard(
                                    onTap: _openCreate,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // Search field.
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: SearchField(
                                    controller: _search,
                                    hint: 'Search collections by name or tag',
                                    onChanged: () => setState(() {}),
                                  ),
                                ),

                                const SizedBox(height: 12),

                                // Collection tiles fill the rest of the screen.
                                Expanded(
                                  child: ListView.separated(
                                    // Bottom space so the last tile is not
                                    // hidden behind the "Collected" bar.
                                    padding: EdgeInsets.fromLTRB(
                                      24,
                                      0,
                                      24,
                                      keyboardOpen ? 8 : barHeight + 8,
                                    ),
                                    itemCount: visible.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 8),
                                    itemBuilder: (_, index) {
                                      return CollectionTile(
                                        collection: visible[index],
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),

                            if (!keyboardOpen)
                              _CollectedSheet(
                                controller: _sheet,
                                closedSize: closedSize,
                                barHeight: barHeight,
                                media: _media,
                              ),
                          ],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// Bottom section: swipe up to see the saved media, swipe down to close.
class _CollectedSheet extends StatelessWidget {
  final DraggableScrollableController controller;
  final double closedSize;
  final double barHeight;
  final List<CollectionMedia> media;

  const _CollectedSheet({
    required this.controller,
    required this.closedSize,
    required this.barHeight,
    required this.media,
  });

  // Tapping the bar also opens and closes the section.
  void _toggle() {
    if (!controller.isAttached) return;
    final isOpen = controller.size > (closedSize + 1) / 2;
    controller.animateTo(
      isOpen ? closedSize : 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    const radius = BorderRadius.vertical(top: Radius.circular(20));

    return DraggableScrollableSheet(
      controller: controller,
      initialChildSize: closedSize,
      minChildSize: closedSize,
      maxChildSize: 1,
      snap: true,
      builder: (context, scrollController) {
        return DecoratedBox(
          decoration: const BoxDecoration(
            color: AppColors.white,
            borderRadius: radius,
            boxShadow: [
              BoxShadow(
                color: Color(0x1F000000),
                blurRadius: 12,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: radius,
            child: CustomScrollView(
              controller: scrollController,
              physics: const ClampingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                // This bar stays at the top while the media scrolls.
                PinnedHeaderSliver(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _toggle,
                    child: Container(
                      height: barHeight,
                      color: AppColors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppColors.border,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Collected',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: CollectionMediaDump(
                    items: media,
                    onItemTap: (item) => _openCollected(media, item),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DesktopBody extends StatelessWidget {
  final TextEditingController search;
  final List<Collection> visible;
  final List<CollectionMedia> media;
  final DraggableScrollableController controller;
  final double barHeight;
  final bool keyboardOpen;
  final VoidCallback onCreateTap;
  final VoidCallback onSearchChanged;

  const _DesktopBody({
    required this.search,
    required this.visible,
    required this.media,
    required this.controller,
    required this.barHeight,
    required this.keyboardOpen,
    required this.onCreateTap,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final closedSize = (barHeight / constraints.maxHeight).clamp(0.0, 1.0);

        return Stack(
          children: [
            // Same vertical content arrangement and scrolling as mobile.
            Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                      child: _CreateCollectionCard(onTap: onCreateTap),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: SearchField(
                        controller: search,
                        hint: 'Search collections by name or tag',
                        onChanged: onSearchChanged,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          24,
                          0,
                          24,
                          keyboardOpen ? 8 : barHeight + 8,
                        ),
                        itemCount: visible.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (_, index) =>
                            CollectionTile(collection: visible[index]),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Same draggable, expandable Collected panel as mobile.
            if (!keyboardOpen)
              Align(
                alignment: Alignment.bottomCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 760),
                  child: _CollectedSheet(
                    controller: controller,
                    closedSize: closedSize,
                    barHeight: barHeight,
                    media: media,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _CreateCollectionCard extends StatelessWidget {
  final VoidCallback onTap;

  const _CreateCollectionCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        foregroundPainter: _DashedBorderPainter(),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: collectionGradient(),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: SvgPicture.asset(
                  'assets/icons/create_new_collection_icon.svg',
                  width: 50,
                  height: 50,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Create new collection',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: AppColors.black,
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

class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..shader = const LinearGradient(
        colors: [AppColors.primary, AppColors.primary2],
      ).createShader(rect);

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(16)));

    for (final metric in path.computeMetrics()) {
      for (double start = 0; start < metric.length; start += 8) {
        canvas.drawPath(metric.extractPath(start, start + 4), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
