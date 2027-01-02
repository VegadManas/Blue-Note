import 'package:bluenote/models/notification_item.dart';
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/notification_screen/widgets/notification_card.dart';
import 'package:bluenote/screens/notification_screen/widgets/notification_tile.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:bluenote/widgets/category_chips.dart';

import 'package:material_ui/material_ui.dart';

import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Tile and text size on phones.
  static const double _tileScale = 1.15;
  // Tile and text size on PC.
  static const double _desktopTileScale = 0.9;

  int selectedIndex = 0;

  final List<String> categories = [
    'All',
    'Likes',
    'Comments',
    'Mentions',
    'Follows',
    'Reposts',
  ];

  static final _notifications = [
    NotificationItem(
      id: '1',
      type: NotificationType.followRequest,
      userName: 'Milo',
      avatarImage: 'assets/images/popular/creator_3.jpg',
      timeAgo: '8m ago',
      detail: '4 mutuals',
    ),
    const NotificationItem(
      id: '2',
      type: NotificationType.comment,
      postId: 'demo_comment',
      userName: 'Kenji',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      thumbnailImage: 'assets/images/posts/post_6.jpg',
      timeAgo: '42m',
      commentText: 'Love the warm grain on this 35mm roll!',
    ),
    const NotificationItem(
      id: '3',
      type: NotificationType.mention,
      postId: 'demo_mention',
      userName: 'Sara',
      thumbnailImage: 'assets/images/posts/post_7.jpg',
      timeAgo: '2h',
      mentionHandle: '@linnea.notes',
      mentionText: 'We need to visit this studio next!',
    ),
    const NotificationItem(
      id: '4',
      type: NotificationType.repost,
      postId: 'demo_repost',
      userName: 'Milo',
      thumbnailImage: 'assets/images/posts/post_4.jpg',
      timeAgo: '3h',
      postTitle: 'Warm lamp & clean desk corner',
    ),
    const NotificationItem(
      id: '5',
      type: NotificationType.follow,
      userName: 'Sara',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      timeAgo: '5h ago',
      detail: 'Tokyo',
    ),
    const NotificationItem(
      id: '6',
      type: NotificationType.likesSaves,
      userName: 'Linnea',
      thumbnailImage: 'assets/images/posts/post_1.jpg',
      timeAgo: '18m',
      postTitle: 'Quiet matcha mornings',
      otherCount: 14,
      likerAvatars: [
        'assets/images/profiles/profile_1.jpg',
        'assets/images/profiles/profile_2.jpg',
        'assets/images/profiles/profile_3.jpg',
      ],
    ),
    NotificationItem(
      id: '1',
      type: NotificationType.followRequest,
      userName: 'Milo',
      avatarImage: 'assets/images/popular/creator_3.jpg',
      timeAgo: '8m ago',
      detail: '4 mutuals',
    ),
    const NotificationItem(
      id: '2',
      type: NotificationType.comment,
      postId: 'demo_comment',
      userName: 'Kenji',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      thumbnailImage: 'assets/images/posts/post_6.jpg',
      timeAgo: '42m',
      commentText: 'Love the warm grain on this 35mm roll!',
    ),
    const NotificationItem(
      id: '3',
      type: NotificationType.mention,
      postId: 'demo_mention',
      userName: 'Sara',
      thumbnailImage: 'assets/images/posts/post_7.jpg',
      timeAgo: '2h',
      mentionHandle: '@linnea.notes',
      mentionText: 'We need to visit this studio next!',
    ),
    const NotificationItem(
      id: '4',
      type: NotificationType.repost,
      postId: 'demo_repost',
      userName: 'Milo',
      thumbnailImage: 'assets/images/posts/post_4.jpg',
      timeAgo: '3h',
      postTitle: 'Warm lamp & clean desk corner',
    ),
    const NotificationItem(
      id: '5',
      type: NotificationType.follow,
      userName: 'Sara',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      timeAgo: '5h ago',
      detail: 'Tokyo',
    ),
    const NotificationItem(
      id: '6',
      type: NotificationType.likesSaves,
      userName: 'Linnea',
      thumbnailImage: 'assets/images/posts/post_1.jpg',
      timeAgo: '18m',
      postTitle: 'Quiet matcha mornings',
      otherCount: 14,
      likerAvatars: [
        'assets/images/profiles/profile_1.jpg',
        'assets/images/profiles/profile_2.jpg',
        'assets/images/profiles/profile_3.jpg',
      ],
    ),
  ];

  // Demo posts for the UI only. Replace with real posts later.
  static const List<PostItem> _posts = [
    PostItem(
      id: 'demo_comment',
      profileImage: 'assets/images/profiles/profile_1.jpg',
      userName: 'Linnea',
      location: 'Tokyo',
      timeAgo: '1d',
      postImage: 'assets/images/posts/post_6.jpg',
      likeCount: 24,
      commentCount: 3,
      commentUserName: 'Linnea',
      commentText: '35mm afternoon',
    ),
    PostItem(
      id: 'demo_mention',
      profileImage: 'assets/images/profiles/profile_1.jpg',
      userName: 'Sara',
      location: 'Tokyo',
      timeAgo: '1d',
      postImage: 'assets/images/posts/post_7.jpg',
      likeCount: 24,
      commentCount: 3,
      commentUserName: 'Sara',
      commentText: 'Studio visit',
    ),
    PostItem(
      id: 'demo_repost',
      profileImage: 'assets/images/profiles/profile_1.jpg',
      userName: 'Linnea',
      location: 'Tokyo',
      timeAgo: '1d',
      postImage: 'assets/images/posts/post_4.jpg',
      likeCount: 24,
      commentCount: 3,
      commentUserName: 'Linnea',
      commentText: 'Warm lamp & clean desk corner',
    ),
  ];

  void _openPost(NotificationItem item) {
    final index = _posts.indexWhere((post) => post.id == item.postId);
    if (index == -1) return; // No verified post: do nothing.

    Get.toNamed(
      AppRoutes.reelspost,
      arguments: {
        'posts': _posts,
        'index': index,
        'openComments': item.type == NotificationType.comment,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 600;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: FractionallySizedBox(
            widthFactor: isWide ? 0.4 : 1,
            child: Column(
              children: [
                AppHeader(
                  title: 'Notification',

                  leading: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                ),

                // Notification Categories
                CategoryChips(
                  categories: categories,
                  selectedIndex: selectedIndex,
                  onSelected: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                ),

                // Notification Content
                Expanded(
                  child: Container(
                    color: AppColors.offWhite,
                    // Stops very large phone fonts from breaking the cards.
                    child: MediaQuery.withClampedTextScaling(
                      maxScaleFactor: 1.2,
                      child: NotificationScale(
                        scale: isWide ? _desktopTileScale : _tileScale,
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                          itemCount: _notifications.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = _notifications[index];

                            return NotificationTile(
                              item: item,
                              onTap: switch (item.type) {
                                NotificationType.comment ||
                                NotificationType.mention ||
                                NotificationType.repost => () => _openPost(
                                  item,
                                ),
                                _ => null,
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
