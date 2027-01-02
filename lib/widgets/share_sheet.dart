import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/story_share_sheet.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the share sheet (people list and Share) for one picture.
/// Used by the story screen and the reels / post screen.
/// If Send is used, it completes only after that chat is closed, so a paused
/// story stays paused until then.
Future<void> showShareSheet(BuildContext context, String imagePath) async {
  final person = await showModalBottomSheet<ShareRecipient>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white.withValues(alpha: 0),
    builder: (_) => StoryShareSheet(imagePath: imagePath),
  );
  if (person == null) return;

  await Get.toNamed(
    AppRoutes.chatscreen,
    arguments: {'name': person.name, 'avatar': person.avatar},
    // Forwarding from a chat must still open the other person's chat.
    preventDuplicates: false,
  );
}
