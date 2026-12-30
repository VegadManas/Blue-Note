import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// Light but solid colors (no opacity).
LinearGradient collectionGradient() => LinearGradient(
  colors: [
    Color.lerp(AppColors.white, AppColors.primary, 0.12)!,
    Color.lerp(AppColors.white, AppColors.primary2, 0.12)!,
  ],
);
LinearGradient snackbarGradient() => LinearGradient(
  colors: [
    Color.lerp(AppColors.white, AppColors.primary, 0.25)!,
    Color.lerp(AppColors.white, AppColors.primary2, 0.25)!,
  ],
);
