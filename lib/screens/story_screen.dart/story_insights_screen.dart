// Story Insights panel. Works with touch and mouse, in portrait, landscape
// and on wide screens (centred, at most 600 wide).
import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/models/story_insights.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/activity_tab.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/insights_tabs.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class StoryInsightsScreen extends StatefulWidget {
  const StoryInsightsScreen({
    super.key,
    required this.controller,
    this.onSendTap,
    this.onDeleteTap,
  });

  final DraggableScrollableController controller;
  final ValueChanged<StoryActivityItem>? onSendTap;

  // The bin button. The story screen asks before deleting.
  final VoidCallback? onDeleteTap;

  // Panel opens at 80% height.
  static const double openSize = 0.80;

  @override
  State<StoryInsightsScreen> createState() => _StoryInsightsScreenState();
}

class _StoryInsightsScreenState extends State<StoryInsightsScreen> {
  static const double _maxWidth = 600;

  static const _insights = StoryInsights(
    views: 201238,
    viewers: 64,
    likes: 4,
    replies: 1,
    shares: 0,
    exited: 36,
    forwards: 31,
    nextStory: 17,
    profileVisits: 1,
    follows: 0,
  );

  // Mock data. Replace with the API list later.
  static const _activity = [
    StoryActivityItem(
      userId: '1',
      username: 'linnea.v',
      fullName: 'Linnea V',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      isCommented: true,
      commentText: 'Love the film grain on this shot!',
      commentTime: '2w ago',
      isLiked: true,
    ),
    StoryActivityItem(
      userId: '2',
      username: 'kenji.m',
      fullName: 'Kenji Mori',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      isStoryReplied: true,
      replyText: 'Wait, which lens did you shoot this on?',
      isLiked: true,
    ),
    StoryActivityItem(
      userId: '3',
      username: 'sara.k',
      fullName: 'Sara Kim',
      avatarImage: 'assets/images/profiles/profile_3.jpg',
      isLiked: true,
    ),
    StoryActivityItem(
      userId: '4',
      username: 'milo.r',
      fullName: 'Milo Reyes',
      avatarImage: 'assets/images/profiles/profile_4.png',
      isLiked: true,
    ),
    StoryActivityItem(
      userId: '4',
      username: 'milo.r',
      fullName: 'Milo Reyes',
      avatarImage: 'assets/images/profiles/defult_profile_1.png',
      isLiked: true,
    ),
    StoryActivityItem(
      userId: '4',
      username: 'milo.r',
      fullName: 'Milo Reyes',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      isLiked: true,
    ),
  ];

  static const double _openSize = StoryInsightsScreen.openSize;

  // Only enough for the handle and tabs, so lists still fit in landscape.
  static const double _minLayoutHeight = 120;

  DraggableScrollableController get _sheet => widget.controller;

  int _tab = 1;

  // Dragging the handle or tab bar resizes the panel.
  void _onDrag(DragUpdateDetails details) {
    if (!_sheet.isAttached) return;
    final size = _sheet.size - _sheet.pixelsToSize(details.delta.dy);
    _sheet.jumpTo(size.clamp(0.0, _openSize));
  }

  void _onDragEnd(DragEndDetails details) {
    if (!_sheet.isAttached) return;
    final speed = details.primaryVelocity ?? 0; // negative means upwards
    final close = speed > 300 || (speed > -300 && _sheet.size < _openSize / 2);
    _sheet.animateTo(
      close ? 0 : _openSize,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        // Lets a mouse and trackpad drag like a finger.
        child: ScrollConfiguration(
          behavior: ScrollConfiguration.of(context)
              .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
          child: DraggableScrollableSheet(
            controller: _sheet,
            initialChildSize: 0,
            minChildSize: 0,
            maxChildSize: _openSize,
            snap: true,
            snapSizes: const [_openSize],
            builder: (_, scrollController) => _buildPanel(scrollController),
          ),
        ),
      ),
    );
  }

  Widget _buildPanel(ScrollController scrollController) {
    return Material(
      color: AppColors.offWhite,
      clipBehavior: Clip.antiAlias,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: LayoutBuilder(
        builder: (_, constraints) {
          final height = constraints.maxHeight < _minLayoutHeight
              ? _minLayoutHeight
              : constraints.maxHeight;

          return OverflowBox(
            alignment: Alignment.topCenter,
            minHeight: height,
            maxHeight: height,
            child: Column(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onVerticalDragUpdate: _onDrag,
                  onVerticalDragEnd: _onDragEnd,
                  child: Column(children: [_buildHandle(), _buildTabs()]),
                ),
                Expanded(
                  // Keeps content clear of notches in landscape.
                  child: SafeArea(
                    top: false,
                    child: PrimaryScrollController(
                      controller: scrollController,
                      // Without this, desktop lists ignore the controller.
                      automaticallyInheritForPlatforms: TargetPlatform.values
                          .toSet(),
                      child: _tab == 0
                          ? const InsightsTab(data: _insights)
                          : ActivityTab(
                              users: _activity,
                              onSendTap: widget.onSendTap,
                            ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHandle() {
    return Container(
      width: double.infinity,
      color: AppColors.white,
      alignment: Alignment.center,
      padding: const EdgeInsets.only(top: 10, bottom: 4),
      child: Container(
        width: 36,
        height: 4,
        decoration: BoxDecoration(
          color: AppColors.chipBorder,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.chipBorder.withValues(alpha: 0.7),
          ),
        ),
      ),
      padding: const EdgeInsets.only(left: 8, right: 8),
      child: Row(
        children: [
          _TabIcon(
            icon: Icons.bar_chart,
            selected: _tab == 0,
            onTap: () => setState(() => _tab = 0),
          ),
          _TabIcon(
            icon: Icons.group_outlined,
            selected: _tab == 1,
            onTap: () => setState(() => _tab = 1),
          ),
          const Spacer(),
          if (_tab == 0)
            IconButton(onPressed: () {}, icon: const Icon(Icons.trending_up)),
          IconButton(
            onPressed: widget.onDeleteTap,
            tooltip: 'Delete story',
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}

class _TabIcon extends StatelessWidget {
  const _TabIcon({
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          children: [
            const SizedBox(height: 10),
            Icon(icon, color: selected ? AppColors.button : AppColors.black),
            const SizedBox(height: 8),
            Container(
              height: 2.5,
              color: selected ? AppColors.button : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}
