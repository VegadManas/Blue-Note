/*
 Bottom sheet for the three dots button on a post. Open it with
 showPostOptionsSheet(). It uses GetX (Get.bottomSheet) and returns the tapped option, or null when the
 sheet is closed without choosing one.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

enum PostOption {
  whySeeing(Icons.info_outline, 'Why you’re seeing this'),
  interested(Icons.check_circle_outline, 'Interested'),
  notInterested(Icons.highlight_off, 'Not interested'),
  report(Icons.report_gmailerrorred_outlined, 'Report');

  const PostOption(this.icon, this.label);

  final IconData icon;
  final String label;
}

Future<PostOption?> showPostOptionsSheet() {
  return Get.bottomSheet<PostOption>(
    const _PostOptionsSheet(),
    // Lets the sheet grow with large text instead of overflowing.
    isScrollControlled: true,
    // Slide up and slide down speed.
    enterBottomSheetDuration: const Duration(milliseconds: 250),
    exitBottomSheetDuration: const Duration(milliseconds: 200),
  );
}

class _PostOptionsSheet extends StatelessWidget {
  const _PostOptionsSheet();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(top: 10, bottom: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Small line at the top of the sheet.
              Container(width: 36, height: 1.5, color: AppColors.black),
              const SizedBox(height: 14),
              for (final option in PostOption.values) _OptionRow(option),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow(this.option);

  final PostOption option;

  @override
  Widget build(BuildContext context) {
    final color = option == PostOption.report
        ? AppColors.danger
        : AppColors.black;

    return InkWell(
      onTap: () => Get.back(result: option),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: Row(
          children: [
            Icon(option.icon, size: 20, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                option.label,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
