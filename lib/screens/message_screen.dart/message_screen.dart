/*
 Message screen: header and search bar (already built), the four category
 tiles, and the list of conversations for the selected category. It is ONE
 screen, tapping a tile only changes which items are shown, using the tags on
 MessageItem (see message_item.dart). All data is static mock data. Later the
 list can come from a controller, the tiles and rows stay the same.
*/
import 'package:bluenote/screens/message_screen.dart/widgests/instance_stack.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_category_tabs.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_header.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_list.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_search_bar.dart';
import 'package:bluenote/models/instance_item.dart';
import 'package:bluenote/models/message_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
  static const _messages = [
    MessageItem(
      id: '1',
      name: 'Liam',
      lastMessage: 'Sent you the video of an animal',
      time: '12m',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      unreadCount: 4,
    ),
    MessageItem(
      id: '2',
      name: 'Linnea',
      lastMessage: 'Sent you the gallery spot in Daikanyama!',
      time: '24m',
      unreadCount: 2,
      avatarImage: 'assets/images/profiles/profile_1.jpg',
    ),
    MessageItem(
      id: '3',
      name: 'School Friends',
      lastMessage: 'Sent you the video of an animal',
      time: '12m',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      kind: MessageKind.group,
      unreadCount: 4,
    ),
    MessageItem(
      id: '4',
      name: 'Design Community',
      lastMessage: 'Sent you the gallery spot in Daikanyama!',
      time: '24m',
      kind: MessageKind.group,
      unreadCount: 2,
      avatarImage: 'assets/images/profiles/profile_1.jpg',
    ),
    MessageItem(
      id: '5',
      name: 'Tokyo Cafe Hoppers',
      lastMessage: 'Milo: Dropped the map pin for Shibuya roastery',
      time: '1h',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      kind: MessageKind.group,
      showChevron: true,
    ),
    MessageItem(
      id: '6',
      name: 'Kenji',
      lastMessage: 'Which 35mm film stock did you shoot on?',
      time: '2h',
      showChevron: true,
      avatarImage: 'assets/images/profiles/profile_1.jpg',
    ),
    MessageItem(
      id: '7',
      name: 'Group Therapy',
      lastMessage: 'Which 35mm film stock did you shoot on?',
      time: '2h',
      kind: MessageKind.group,
      showChevron: true,
      avatarImage: 'assets/images/profiles/profile_1.jpg',
    ),
    MessageItem(
      id: '8',
      name: 'Stina',
      lastMessage: "2 message requests from accounts you don't follow",
      time: '3h',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      showChevron: true,
    ),
    MessageItem(
      id: '9',
      name: 'Commy',
      lastMessage: '#AutumnFilmChallenge is live \u2014 share your top 4 shots',
      time: 'Yesterday',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
    ),
    MessageItem(
      id: '10',
      name: 'Shinno',
      lastMessage: 'Sent you the video of an animal',
      time: '12m',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      isRequest: true,
      unreadCount: 4,
    ),
    MessageItem(
      id: '11',
      name: 'LINNA',
      lastMessage: 'Sent you the gallery spot in Daikanyama!',
      time: '24m',
      isRequest: true,
      unreadCount: 2,
      avatarImage: 'assets/images/profiles/profile_1.jpg',
    ),
    MessageItem(
      id: '12',
      name: 'Tokyo Cafe Hoppers',
      lastMessage: 'Milo: Dropped the map pin for Shibuya roastery',
      time: '1h',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      kind: MessageKind.group,
      isRequest: true,
      showChevron: true,
    ),
    MessageItem(
      id: '13',
      name: 'Commy',
      lastMessage: '#AutumnFilmChallenge is live \u2014 share your top 4 shots',
      time: 'Yesterday',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      isRequest: true,
    ),
  ];

  static const _instances = [
    InstanceItem(
      id: '1',
      profileImage: 'assets/images/profiles/profile_4.png',
      postImage: 'assets/images/posts/post_9.jpg',
    ),
  ];

  MessageCategory _selected = MessageCategory.primary;

  @override
  Widget build(BuildContext context) {
    final visible = _messages.where((m) => m.belongsTo(_selected)).toList();

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                MessageHeader(
                  onMenuTap: () => Scaffold.of(context).openDrawer(),
                ),
                const MessageSearchBar(),
                MessageCategoryTabs(
                  selected: _selected,
                  onSelected: (category) =>
                      setState(() => _selected = category),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                    child: MessageList(items: visible),
                  ),
                ),
              ],
            ),
            const Positioned(
              right: 0,
              bottom: 16,
              child: InstanceStack(instances: _instances),
            ),
          ],
        ),
      ),
    );
  }
}
