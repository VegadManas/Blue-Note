import 'package:bluenote/screens/story_screen.dart/widgets/story_share_sheet.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Opens the share sheet (people list and Share) for one picture.
/// Used by the story screen and the reels / post screen.
Future<void> showShareSheet(BuildContext context, String imagePath) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.white.withValues(alpha: 0),
    builder: (_) => StoryShareSheet(imagePath: imagePath),
  );
}
