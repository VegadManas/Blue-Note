import 'package:bluenote/widgets/app_header.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/collaborator.dart';
import 'package:bluenote/models/collection.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collaborator_section.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collection_gradient.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pill_button.dart';
import 'package:bluenote/theme/app_colors.dart';

const _friends = [
  Collaborator(
    id: '1',
    name: 'Maya ✨',
    username: '@maya_lin',
    avatar: 'assets/images/profiles/profile_1.jpg',
  ),
];

class CreateCollectionScreen extends StatefulWidget {
  const CreateCollectionScreen({super.key});

  @override
  State<CreateCollectionScreen> createState() => _CreateCollectionScreenState();
}

class _CreateCollectionScreenState extends State<CreateCollectionScreen> {
  final _name = TextEditingController();
  final _invited = <String>{};

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _toggleInvite(String id) {
    setState(() {
      if (!_invited.remove(id)) {
        _invited.add(id);
      }
    });
  }

  void _create() {
    final name = _name.text.trim();

    if (name.isEmpty) {
      Get.snackbar('Collection name', 'Please enter a collection name');
      return;
    }

    // API later: send name and invited ids, then use the server's data.
    Get.back(
      result: Collection(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        updatedAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.border),
    );

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: 'Create collection',
              height: 56,
              titleSize: 18,
              titleColor: AppColors.black,
              titleWeight: FontWeight.w600,
              backgroundColor: AppColors.white,
              leading: IconButton(
                onPressed: Get.back,
                icon: const Icon(Icons.close, color: AppColors.black),
              ),
              showActions: false,
              showActionButton: false,
              padding: EdgeInsets.zero,
            ),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: isDesktop ? 640 : double.infinity,
                  ),
                  child: ListView(
                    padding: EdgeInsets.all(isDesktop ? 32 : 24),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: collectionGradient(),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(17.0),
                              child: SvgPicture.asset(
                                'assets/icons/create_new_collection_icon.svg',
                                width: 96,
                                height: 96,
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Shows the typed name while the user types.
                            ValueListenableBuilder(
                              valueListenable: _name,
                              builder: (_, value, _) => Text(
                                value.text.trim().isEmpty
                                    ? 'Untitled collection'
                                    : value.text.trim(),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Collection name',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.black,
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _name,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.white,
                          enabledBorder: outline,
                          focusedBorder: outline,
                        ),
                      ),
                      const SizedBox(height: 16),
                      CollaboratorSection(
                        friends: _friends,
                        invitedIds: _invited,
                        onAdd: () {}, // TODO: open the friend picker
                        onInvite: (friend) => _toggleInvite(friend.id),
                      ),
                      const SizedBox(height: 12),
                      ConstrainedBox(
                        // At least 44 tall, and taller for large text.
                        constraints: const BoxConstraints(minHeight: 44),
                        child: PillButton(
                          text: 'Create',
                          onTap: _create,
                          filled: true,
                        ),
                      ),
                    ],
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
