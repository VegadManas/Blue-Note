import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class MessageSearchBar extends StatelessWidget {
  const MessageSearchBar({
    super.key,
    this.hint = 'Search  friends, group',
    this.onCameraTap,
  });

  final String hint;
  final VoidCallback? onCameraTap;

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(24),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: TextField(
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.hint, fontSize: 15),
          prefixIcon: const Icon(
            Icons.search,
            color: AppColors.black,
            size: 26,
          ),
          filled: true,
          fillColor: AppColors.chipBackground,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
          enabledBorder: _border(AppColors.chipBorder),
          focusedBorder: _border(AppColors.button),
        ),
      ),
    );
  }
}
