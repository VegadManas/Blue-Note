import 'package:bluenote/widgets/app_header.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/board_item.dart';
import 'package:bluenote/models/collaborator.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collaborator_tile.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pill_button.dart';
import 'package:bluenote/theme/app_colors.dart';

const _ideas = [
  'Matcha Spots',
  'Shibuya Night Walk',
  'Minimal Desk',
  'Analog Grain',
];

const _friends = [
  Collaborator(
    id: '1',
    name: 'Maya ✨',
    username: '@maya_lin',
    avatar: 'assets/images/profiles/profile_1.jpg',
  ),
];

class CreateBoardScreen extends StatefulWidget {
  const CreateBoardScreen({super.key});

  @override
  State<CreateBoardScreen> createState() => _CreateBoardScreenState();
}

class _CreateBoardScreenState extends State<CreateBoardScreen> {
  static const _heading = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  static final _outline = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: AppColors.border),
  );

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

  void _selectIdea(String idea) {
    _name.value = TextEditingValue(
      text: idea,
      selection: TextSelection.collapsed(offset: idea.length),
    );
  }

  void _create() {
    final name = _name.text.trim();

    if (name.isEmpty) {
      Get.snackbar('Board name', 'Please enter a board name');
      return;
    }

    // API later: send name and _invited.toList(), then use the server's id.
    Get.back(
      result: Board(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: 'Create board',
              height: 56,
              titleSize: 18,
              titleColor: AppColors.black,
              titleWeight: FontWeight.w600,
              backgroundColor: AppColors.white,
              leading: IconButton(
                onPressed: Get.back,
                icon: const Icon(Icons.close, color: AppColors.black),
              ),
              actions: [
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: PillButton(
                    text: 'Create',
                    onTap: _create,
                    filled: true,
                  ),
                ),
              ],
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
                      const Text('Board name', style: _heading),
                      const SizedBox(height: 10),
                      TextField(
                        controller: _name,
                        autofocus: false,
                        textInputAction: TextInputAction.done,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.white,
                          enabledBorder: _outline,
                          focusedBorder: _outline,
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Ideas for you',
                        style: TextStyle(fontSize: 13, color: AppColors.muted),
                      ),
                      const SizedBox(height: 8),
                      _IdeaChips(ideas: _ideas, onSelected: _selectIdea),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Collaborators', style: _heading),
                                Text(
                                  'Invite friends to save pins together',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          PillButton(
                            text: 'Add',
                            svgAsset: 'assets/icons/add_ppl.svg',
                            onTap: () {}, // TODO: open the friend picker
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      for (final friend in _friends)
                        CollaboratorTile(
                          friend: friend,
                          isInvited: _invited.contains(friend.id),
                          onInvite: () => _toggleInvite(friend.id),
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

class _IdeaChips extends StatelessWidget {
  final List<String> ideas;
  final ValueChanged<String> onSelected;

  const _IdeaChips({required this.ideas, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final idea in ideas)
          ActionChip(
            label: Text(
              idea,
              style: const TextStyle(fontSize: 13, color: AppColors.black),
            ),
            backgroundColor: AppColors.chipBackground,
            side: const BorderSide(color: AppColors.chipBorder),
            shape: const StadiumBorder(),
            onPressed: () => onSelected(idea),
          ),
      ],
    );
  }
}
