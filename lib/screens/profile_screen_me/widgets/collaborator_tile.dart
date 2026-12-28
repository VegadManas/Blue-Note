import 'package:material_ui/material_ui.dart';

import 'package:bluenote/models/collaborator.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/pill_button.dart';

class CollaboratorTile extends StatelessWidget {
  final Collaborator friend;
  final bool isInvited;
  final VoidCallback onInvite;

  const CollaboratorTile({
    super.key,
    required this.friend,
    required this.isInvited,
    required this.onInvite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: 40,
              child: AppImage(friend.avatar),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  friend.name,
                  style: const TextStyle(fontSize: 14, color: AppColors.black),
                ),
                Text(
                  friend.username,
                  style: const TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
          PillButton(text: isInvited ? 'Invited' : 'Invite', onTap: onInvite),
        ],
      ),
    );
  }
}
