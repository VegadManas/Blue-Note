import 'package:bluenote/widgets/app_header.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/collection.dart';
import 'package:bluenote/models/collection_media.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_gradient.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_media_dump.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_tile.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/search_field.dart';
import 'package:bluenote/theme/app_colors.dart';

const _dir = 'assets/images/posts';

Collection _mock(
  String id,
  String name,
  int post,
  Map<String, int> counts,
  Duration age, {
  bool isPinned = false,
  bool isLocked = false,
}) => Collection(
  id: id,
  name: name,
  imagePath: '$_dir/post_$post.jpg',
  counts: counts,
  updatedAt: DateTime.now().subtract(age),
  isPinned: isPinned,
  isLocked: isLocked,
);

CollectionMedia _mockMedia(String id, String file, CollectionMediaType type) =>
    CollectionMedia(id: id, imagePath: '$_dir/$file.jpg', type: type);

class AllCollectionsScreen extends StatefulWidget {
  const AllCollectionsScreen({super.key});

  @override
  State<AllCollectionsScreen> createState() => _AllCollectionsScreenState();
}

class _AllCollectionsScreenState extends State<AllCollectionsScreen> {
  final _search = TextEditingController();

  // Mock data. Replace with the API response later.
  final _collections = <Collection>[
    _mock(
      '1',
      'Home Decor',
      5,
      {'photos': 18, 'reels': 6},
      const Duration(hours: 2),
      isPinned: true,
    ),
    _mock(
      '2',
      'Anime',
      12,
      {'photos': 22, 'reels': 9},
      const Duration(days: 1),
      isLocked: true,
    ),
    _mock(
      '3',
      'IOT',
      2,
      {'notes': 7, 'schematics': 2},
      const Duration(days: 3),
      isPinned: true,
    ),
    _mock('4', 'Kyoto Cafes', 1, {
      'photos': 9,
      'reels': 2,
    }, const Duration(days: 5)),
    _mock('5', 'Synth & Lo-Fi', 7, {'audio reels': 6}, const Duration(days: 7)),
    _mock('6', '35mm Frames', 4, {'film notes': 3}, const Duration(days: 14)),
  ];

  // Mock saved media.
  // Later this will hold what the user saved with the star.
  final _media = <CollectionMedia>[
    _mockMedia('s1', 'post_17', CollectionMediaType.screenshot),
    _mockMedia('s2', 'post_18', CollectionMediaType.screenshot),
    _mockMedia('s3', 'post_19', CollectionMediaType.screenshot),
    _mockMedia('s4', 'post_20', CollectionMediaType.screenshot),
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
                      onCreateTap: _openCreate,
                      onSearchChanged: () => setState(() {}),
                    )
                  : Column(
                      children: [
                        // Create collection card.
                        Padding(
                          padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                          child: _CreateCollectionCard(onTap: _openCreate),
                        ),

                        const SizedBox(height: 12),

                        // Search field.
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: SearchField(
                            controller: _search,
                            hint: 'Search collections by name or tag',
                            onChanged: () => setState(() {}),
                          ),
                        ),

                        const SizedBox(height: 12),

                        // All collection tiles.
                        // Only three approximately visible at once.
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.30,
                          child: ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (_, index) {
                              return CollectionTile(collection: visible[index]);
                            },
                          ),
                        ),

                        // Media dump takes remaining space.
                        Expanded(child: CollectionMediaDump(items: _media)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopBody extends StatelessWidget {
  final TextEditingController search;
  final List<Collection> visible;
  final List<CollectionMedia> media;
  final VoidCallback onCreateTap;
  final VoidCallback onSearchChanged;

  const _DesktopBody({
    required this.search,
    required this.visible,
    required this.media,
    required this.onCreateTap,
    required this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1080),
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(32, 32, 32, 20),
              sliver: SliverList.list(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _CreateCollectionCard(onTap: onCreateTap),
                      ),
                      const SizedBox(width: 24),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 380),
                        child: SearchField(
                          controller: search,
                          hint: 'Search collections by name or tag',
                          onChanged: onSearchChanged,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 20),
              sliver: SliverGrid.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 12,
                  mainAxisExtent:
                      86 +
                      (MediaQuery.textScalerOf(context).scale(16) - 16).clamp(
                            0.0,
                            16.0,
                          ) *
                          4,
                ),
                itemCount: visible.length,
                itemBuilder: (_, i) => CollectionTile(collection: visible[i]),
              ),
            ),

            SliverPadding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
              sliver: SliverToBoxAdapter(
                child: CollectionMediaDump(items: media),
              ),
            ),
          ],
        ),
      ),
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
