import 'package:bluenote/theme/app_colors.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

Widget _sheet(Widget child) => Material(
  color: AppColors.white,
  borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
  child: SafeArea(
    top: false,
    child: Padding(padding: const EdgeInsets.all(16), child: child),
  ),
);

/// Returns the chosen sticker, or null.
Future<String?> showStickerSheet() {
  return Get.bottomSheet<String>(
    _sheet(
      Wrap(
        alignment: WrapAlignment.spaceAround,
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final sticker in const [
            '😂',
            '😍',
            '🥳',
            '😎',
            '🙌',
            '💜',
            '📸',
            '☕',
          ])
            GestureDetector(
              onTap: () => Get.back(result: sticker),
              child: Text(sticker, style: const TextStyle(fontSize: 36)),
            ),
        ],
      ),
    ),
  );
}
