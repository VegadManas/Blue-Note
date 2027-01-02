import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/widgets/app_drawer.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/instance_stack.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_category_tabs.dart';

import 'package:bluenote/screens/message_screen.dart/widgests/message_list.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_search_bar.dart';
import 'package:bluenote/models/instance_item.dart';
import 'package:bluenote/models/message_item.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_header.dart' show AppHeader;
import 'package:material_ui/material_ui.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';

class MessageScreen extends StatefulWidget {
  const MessageScreen({super.key});

  // Public so the New Group Chat screen can show the same chats.
  static const messages = [
    MessageItem(
      id: '1',
      name: 'Liam',
      lastMessage: 'Sent you the video of an animal',
      time: '12m',
      avatarImage: 'assets/images/profiles/defult_profile_1.png',
      unreadCount: 4,
    ),
    MessageItem(
      id: '2',
      name: 'Linnea',
      lastMessage: 'Sent you the gallery spot in Daikanyama!',
      time: '24m',
      avatarImage: 'assets/images/profiles/profile_1.jpg',
      unreadCount: 2,
    ),
    MessageItem(
      id: '3',
      name: 'School Friends',
      lastMessage: 'Sent you the video of an animal',
      time: '12m',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      kind: MessageKind.group,
      unreadCount: 4,
    ),
    MessageItem(
      id: '4',
      name: 'Design Community',
      lastMessage: 'Sent you the gallery spot in Daikanyama!',
      time: '24m',
      avatarImage: 'assets/images/profiles/profile_3.jpg',
      kind: MessageKind.group,
      unreadCount: 2,
    ),
    MessageItem(
      id: '5',
      name: 'Tokyo Cafe Hoppers',
      lastMessage: 'Milo: Dropped the map pin for Shibuya roastery',
      time: '1h',
      avatarImage: 'assets/images/profiles/defult_profile_2.png',
      kind: MessageKind.group,
      showChevron: true,
    ),
    MessageItem(
      id: '6',
      name: 'Kenji',
      lastMessage: 'Which 35mm film stock did you shoot on?',
      time: '2h',
      avatarImage: 'assets/images/profiles/profile_4.png',
      showChevron: true,
    ),
    MessageItem(
      id: '7',
      name: 'Group Therapy',
      lastMessage: 'Which 35mm film stock did you shoot on?',
      time: '2h',
      avatarImage: 'assets/images/profiles/defult_profile_1.png',
      kind: MessageKind.group,
      showChevron: true,
    ),
    MessageItem(
      id: '8',
      name: 'Stina',
      lastMessage: "2 message requests from accounts you don't follow",
      time: '3h',
      avatarImage: 'assets/images/profiles/profile_3.jpg',
      showChevron: true,
    ),
    MessageItem(
      id: '9',
      name: 'Commy',
      lastMessage: '#AutumnFilmChallenge is live \u2014 share your top 4 shots',
      time: 'Yesterday',
      avatarImage: 'assets/images/profiles/defult_profile_2.png',
    ),
    MessageItem(
      id: '10',
      name: 'Shinno',
      lastMessage: 'Sent you the video of an animal',
      time: '12m',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      isRequest: true,
      unreadCount: 4,
    ),
    MessageItem(
      id: '11',
      name: 'LINNA',
      lastMessage: 'Sent you the gallery spot in Daikanyama!',
      time: '24m',
      avatarImage: 'assets/images/profiles/profile_4.png',
      isRequest: true,
      unreadCount: 2,
    ),
    MessageItem(
      id: '12',
      name: 'Tokyo Cafe Hoppers',
      lastMessage: 'Milo: Dropped the map pin for Shibuya roastery',
      time: '1h',
      avatarImage: 'assets/images/profiles/defult_profile_1.png',
      kind: MessageKind.group,
      isRequest: true,
      showChevron: true,
    ),
    MessageItem(
      id: '13',
      name: 'Commy',
      lastMessage: '#AutumnFilmChallenge is live \u2014 share your top 4 shots',
      time: 'Yesterday',
      avatarImage: 'assets/images/profiles/profile_2.jpg',
      isRequest: true,
    ),
  ];

  @override
  State<MessageScreen> createState() => _MessageScreenState();
}

class _MessageScreenState extends State<MessageScreen> {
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
    final visible = MessageScreen.messages
        .where((m) => m.belongsTo(_selected))
        .toList();
    final screenWidth = MediaQuery.sizeOf(context).width;
    // PC: 40% of the window, at least 480. Phones: full width.
    final contentWidth = screenWidth >= 600
        ? (screenWidth * 0.4).clamp(480.0, screenWidth)
        : screenWidth;

    return Scaffold(
      drawer: const AppDrawer(),
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: contentWidth,
            child: Stack(
              children: [
                Column(
                  children: [
                    AppHeader(
                      title: 'Message',

                      leading: Builder(
                        builder: (context) => IconButton(
                          onPressed: () {
                            Scaffold.of(context).openDrawer();
                          },
                          icon: SvgPicture.asset(
                            'assets/icons/header_icon/menu.svg',
                            width: 14,
                            height: 14,
                          ),
                        ),
                      ),

                      actions: [
                        IconButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.creategrp);
                          },
                          icon: SvgPicture.asset(
                            'assets/icons/message_screen_icons/add_ppl.svg',
                            width: 24,
                            height: 24,
                          ),
                        ),
                      ],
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
                        child: MessageList(
                          items: visible,
                          onItemTap: (item) => Get.toNamed(
                            AppRoutes.chatscreen,
                            arguments: {
                              'name': item.name,
                              'avatar': item.avatarImage,
                            },
                          ),
                        ),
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
        ),
      ),
    );
  }
}
