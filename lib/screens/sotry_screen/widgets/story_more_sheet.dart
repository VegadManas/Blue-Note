import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// "More" menu of a highlight. Open it with showModalBottomSheet<bool>():
/// it returns true when "Remove from highlight" is tapped.
class StoryMoreSheet extends StatelessWidget {
  const StoryMoreSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.chipBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              // Add or remove a line to change the menu.
              _option(
                context,
                'assets/icons/story_icon_delete.svg',
                'Remove from highlight',
                color: AppColors.danger,
                result: true,
              ),
              _option(
                context,
                'assets/icons/story_icon_edit_highlight.svg',
                'Edit highlight',
              ),
              _option(
                context,
                'assets/icons/story_icon_shareOnBluenote.svg',
                'Share to BlueNote story',
              ),
              _option(context, 'assets/icons/story_icon_share.svg', 'Share'),
              _option(
                context,
                'assets/icons/story_icon_qr.svg',
                'Show QR code',
              ),
              _option(
                context,
                'assets/icons/story_icon_archive.svg',
                'Archive highlight',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Options without a result only close the menu for now.
  Widget _option(
    BuildContext context,
    String iconPath,
    String label, {
    Color color = AppColors.black,
    bool? result,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 28),
      leading: SvgPicture.asset(iconPath, width: 22, height: 22),
      title: Text(label, style: TextStyle(color: color, fontSize: 14)),
      onTap: () => Navigator.of(context).pop(result),
    );
  }
}
