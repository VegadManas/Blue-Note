import 'package:bluenote/models/notification_item.dart';
import 'package:bluenote/screens/notification_screen/widgets/notification_card.dart';
import 'package:bluenote/screens/notification_screen/widgets/notification_tile.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/category_chips.dart';
import 'package:material_ui/material_ui.dart';

import 'package:get/get.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Change this one number to make every notification tile bigger or smaller.
  static const double _tileScale = 1.15;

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
      userName: 'Kenji',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      thumbnailImage: 'assets/images/posts/post_6.jpg',
      timeAgo: '42m',
      commentText: 'Love the warm grain on this 35mm roll!',
    ),
    const NotificationItem(
      id: '3',
      type: NotificationType.mention,
      userName: 'Sara',
      thumbnailImage: 'assets/images/posts/post_7.jpg',
      timeAgo: '2h',
      mentionHandle: '@linnea.notes',
      mentionText: 'We need to visit this studio next!',
    ),
    const NotificationItem(
      id: '4',
      type: NotificationType.repost,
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
      userName: 'Kenji',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      thumbnailImage: 'assets/images/posts/post_6.jpg',
      timeAgo: '42m',
      commentText: 'Love the warm grain on this 35mm roll!',
    ),
    const NotificationItem(
      id: '3',
      type: NotificationType.mention,
      userName: 'Sara',
      thumbnailImage: 'assets/images/posts/post_7.jpg',
      timeAgo: '2h',
      mentionHandle: '@linnea.notes',
      mentionText: 'We need to visit this studio next!',
    ),
    const NotificationItem(
      id: '4',
      type: NotificationType.repost,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Notification Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.arrow_back, color: Colors.black),
                  ),

                  Expanded(
                    child: Center(
                      child: ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          colors: [AppColors.primary, AppColors.primary2],
                        ).createShader(bounds),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10.0),
                          child: const Text(
                            'Notification',
                            style: TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Keeps title centered
                  const SizedBox(width: 48),
                ],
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
                child: NotificationScale(
                  scale: _tileScale,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                    itemCount: _notifications.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        NotificationTile(item: _notifications[index]),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
