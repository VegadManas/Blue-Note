import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

/// Story pop-up with two buttons. onResult gets true for the action
/// button and false for cancel.
class StoryAlert extends StatelessWidget {
  final String title;
  final String message;
  final String actionText;
  final String cancelText;
  final Color actionColor;
  final String? image; // round picture on top, optional
  final ValueChanged<bool> onResult;

  const StoryAlert({
    super.key,
    required this.title,
    required this.message,
    required this.actionText,
    required this.cancelText,
    required this.actionColor,
    required this.onResult,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.border),
      ),
      child: SizedBox(
        width: 280,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              if (image != null) ...[
                Container(
                  width: 68,
                  height: 68,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.chipBorder, width: 2),
                  ),
                  child: ClipOval(child: AppImage(image!)),
                ),
                const SizedBox(height: 14),
              ],
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ),
              const SizedBox(height: 20),
              _button(actionText, actionColor, true),
              _button(cancelText, AppColors.black, false),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(String text, Color color, bool result) {
    return InkWell(
      onTap: () => onResult(result),
      child: Container(
        width: double.infinity,
        height: 44,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
