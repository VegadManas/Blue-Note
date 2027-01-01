/*
 Shows an image from an asset, network URL or local device file.
 A grey placeholder is shown if loading fails.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/local_image.dart';
import 'package:material_ui/material_ui.dart';

class AppImage extends StatelessWidget {
  const AppImage(this.path, {super.key, this.fit = BoxFit.cover});

  final String path;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image(
      image: imageProviderFor(path),
      fit: fit,
      errorBuilder: (_, error, _) {
        debugPrint('Image failed: $path -> $error');
        return const _Placeholder();
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.chipBackground,
      alignment: Alignment.center,
      child: const Icon(Icons.image_outlined, color: AppColors.hint),
    );
  }
}
