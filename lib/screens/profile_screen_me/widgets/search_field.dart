import 'package:material_ui/material_ui.dart';

import 'package:bluenote/theme/app_colors.dart';

class SearchField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final VoidCallback onChanged;
  final bool alwaysShowClear;

  const SearchField({
    super.key,
    required this.controller,
    required this.hint,
    required this.onChanged,
    this.alwaysShowClear = false,
  });

  @override
  Widget build(BuildContext context) {
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: const BorderSide(color: AppColors.chipBorder),
    );
    return TextField(
      controller: controller,
      onChanged: (_) => onChanged(),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
        filled: true,
        fillColor: AppColors.chipBackground,
        isDense: true,
        enabledBorder: outline,
        focusedBorder: outline,
        prefixIcon: const Icon(Icons.search, size: 18, color: AppColors.muted),
        suffixIcon: alwaysShowClear || controller.text.isNotEmpty
            ? IconButton(
                onPressed: () {
                  controller.clear();
                  onChanged();
                },
                icon: const Icon(Icons.close, size: 18, color: AppColors.black),
              )
            : null,
      ),
    );
  }
}
