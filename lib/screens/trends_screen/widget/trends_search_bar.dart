/*
 Rounded search field with a search icon on the left and a camera icon on
 the right. UI only: typing works, but nothing is searched yet. The parent
 can pass a hint and a camera tap callback.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class TrendsSearchBar extends StatelessWidget {
  const TrendsSearchBar({
    super.key,
    this.hint = 'Search trends, creators, tags',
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
      color: AppColors.offWhite,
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
          suffixIcon: IconButton(
            onPressed: onCameraTap,
            icon: SvgPicture.asset(
              'assets/icons/camera-01.svg',
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                AppColors.black,
                BlendMode.srcIn,
              ),
            ),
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
