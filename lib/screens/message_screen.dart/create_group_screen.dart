import 'package:bluenote/models/instance_item.dart';
import 'package:bluenote/screens/message_screen.dart/message_screen.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/instance_stack.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_list.dart';
import 'package:bluenote/screens/message_screen.dart/widgests/message_search_bar.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/theme/app_size.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class CreateGroupScreen extends StatelessWidget {
  const CreateGroupScreen({super.key});

  static const _instances = [
    InstanceItem(
      id: '1',
      profileImage: 'assets/images/profiles/profile_4.png',
      postImage: 'assets/images/posts/post_9.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Same chats as the Message screen, without the message requests.
    final suggested = MessageScreen.messages
        .where((m) => !m.isRequest)
        .toList();
    final screenWidth = MediaQuery.sizeOf(context).width;
    // PC: 40% of the window, at least 480. Phones: full width.
    final contentWidth = screenWidth >= 600
        ? (screenWidth * 0.4).clamp(480.0, screenWidth)
        : screenWidth;

    return Scaffold(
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
                      title: 'New Group Chat',
                      titleColor: AppColors.black,
                      titleSize: AppSizes.appBarSubtitle,
                      titleWeight: FontWeight.w700,
                      height: 56,

                      leading: IconButton(
                        onPressed: () => Get.back(),
                        icon: const Icon(Icons.arrow_back),
                      ),

                      showActions: false,
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.only(bottom: 24),
                        children: [
                          _buildNameField(),
                          const MessageSearchBar(hint: 'Search'),
                          _buildLinkRow(),
                          const Padding(
                            padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
                            child: Text(
                              'Suggested',
                              style: TextStyle(
                                color: AppColors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: MessageList(items: suggested),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Positioned(
                  right: 0,
                  bottom: 70,
                  child: InstanceStack(instances: _instances),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNameField() {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: color),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      child: TextField(
        textInputAction: TextInputAction.done,
        decoration: InputDecoration(
          hintText: 'Group name (Optional)',
          hintStyle: const TextStyle(color: AppColors.hint, fontSize: 15),
          filled: true,
          fillColor: AppColors.chipBackground,
          contentPadding: const EdgeInsets.all(16),
          enabledBorder: border(AppColors.chipBorder),
          focusedBorder: border(AppColors.button),
        ),
      ),
    );
  }

  Widget _buildLinkRow() {
    return InkWell(
      onTap: () {}, // Create the invite link here later.
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: AppColors.chipBackground,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.link, color: AppColors.button),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create Group with a link',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    'Anyone with the link can join the group.',
                    style: TextStyle(color: AppColors.black, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
