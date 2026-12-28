import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/collaborator.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/collaborator_tile.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pill_button.dart';

// Only shows the list. Each screen decides what Add and Invite do.
class CollaboratorSection extends StatelessWidget {
  final List<Collaborator> friends;
  final Set<String> invitedIds;
  final ValueChanged<Collaborator> onInvite;
  final VoidCallback onAdd;

  const CollaboratorSection({
    super.key,
    required this.friends,
    required this.invitedIds,
    required this.onInvite,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Collaborators',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                  Text(
                    'Invite friends to save pins together',
                    style: TextStyle(fontSize: 12, color: AppColors.muted),
                  ),
                ],
              ),
            ),
            PillButton(text: 'Add', icon: Icons.person_add_alt, onTap: onAdd),
          ],
        ),
        const SizedBox(height: 12),
        for (final friend in friends)
          CollaboratorTile(
            friend: friend,
            isInvited: invitedIds.contains(friend.id),
            onInvite: () => onInvite(friend),
          ),
      ],
    );
  }
}
