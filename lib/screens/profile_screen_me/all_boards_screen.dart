import 'package:bluenote/screens/profile_screen_me/widgets/create_bord_card.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/board_card.dart';
import 'package:bluenote/models/board_item.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_header.dart';

import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

const _dir = 'assets/images/posts';

const _mockBoards = [
  Board(
    id: '1',
    name: 'Tokyo Cafes',
    isPinned: true,
    images: ['$_dir/post_1.jpg', '$_dir/post_4.jpg', '$_dir/post_5.jpg'],
  ),
  Board(
    id: '2',
    name: '35mm & Dusk',
    isPinned: true,
    images: ['$_dir/post_4.jpg', '$_dir/post_7.jpg', '$_dir/post_5.jpg'],
  ),
  Board(
    id: '3',
    name: 'Home Decor',
    images: ['$_dir/post_5.jpg', '$_dir/post_1.jpg', '$_dir/post_4.jpg'],
  ),
  Board(
    id: '4',
    name: 'Anime',
    isPrivate: true,
    images: ['$_dir/post_12.jpg', '$_dir/post_13.jpg', '$_dir/post_7.jpg'],
  ),
  Board(
    id: '5',
    name: 'IOT',
    images: ['$_dir/post_5.jpg', '$_dir/post_2.jpg', '$_dir/post_12.jpg'],
  ),
  Board(
    id: '6',
    name: 'Live Sets',
    images: ['$_dir/post_7.jpg', '$_dir/post_3.jpg', '$_dir/post_5.jpg'],
  ),
];

class AllBoardsScreen extends StatefulWidget {
  final bool isOwnProfile;

  const AllBoardsScreen({super.key, this.isOwnProfile = true});

  @override
  State<AllBoardsScreen> createState() => _AllBoardsScreenState();
}

class _AllBoardsScreenState extends State<AllBoardsScreen> {
  final _search = TextEditingController();
  final List<Board> _boards = List.of(_mockBoards);

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _openCreateBoard() async {
    final result = await Get.toNamed(AppRoutes.createboard);
    if (!mounted || result is! Board) return;
    setState(() => _boards.add(result));
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;
    final query = widget.isOwnProfile ? _search.text.trim().toLowerCase() : '';

    final visible = _boards
        .where((b) => b.name.toLowerCase().contains(query))
        .toList();

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: 'All boards',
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
              child: _DesktopFrame(
                enabled: isDesktop,
                child: CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.all(isDesktop ? 32 : 24),
                      sliver: SliverList.list(
                        children: [
                          if (widget.isOwnProfile) ...[
                            CreateBoardCard(
                              width: 174,
                              height: 96,
                              onTap: _openCreateBoard,
                            ),
                            const SizedBox(height: 16),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: isDesktop ? 420 : double.infinity,
                                ),
                                child: _BoardSearchField(
                                  controller: _search,
                                  onChanged: () => setState(() {}),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                          ],
                          if (visible.isEmpty)
                            const Text(
                              'No boards found',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.muted),
                            ),
                        ],
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        isDesktop ? 32 : 24,
                        0,
                        isDesktop ? 32 : 24,
                        isDesktop ? 32 : 24,
                      ),
                      sliver: SliverGrid.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: isDesktop ? 4 : 2,
                          crossAxisSpacing: isDesktop ? 16 : 12,
                          mainAxisSpacing: 22,
                          mainAxisExtent: 144,
                        ),
                        itemCount: visible.length,
                        itemBuilder: (_, i) => BoardCard(board: visible[i]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DesktopFrame extends StatelessWidget {
  final bool enabled;
  final Widget child;

  const _DesktopFrame({required this.enabled, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1080),
        child: child,
      ),
    );
  }
}

class _BoardSearchField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onChanged;

  const _BoardSearchField({required this.controller, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: const BorderSide(color: AppColors.chipBorder),
    );

    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      decoration: InputDecoration(
        hintText: 'Search your boards',
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
        filled: true,
        fillColor: AppColors.chipBackground,
        isDense: true,
        enabledBorder: outline,
        focusedBorder: outline,
        prefixIcon: const Padding(
          padding: EdgeInsets.all(12),
          child: Icon(Icons.search, size: 18, color: AppColors.muted),
        ),
        suffixIcon: IconButton(
          onPressed: () {
            controller.clear();
            onChanged();
          },
          icon: const Icon(Icons.close, size: 18, color: AppColors.black),
        ),
      ),
    );
  }
}
