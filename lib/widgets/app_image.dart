/*
 Shows an image from either an asset path or a network URL, depending on the
 string. Shared so every screen can switch from local images to API images
 without code changes. A grey placeholder is shown if loading fails.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppImage extends StatelessWidget {
  const AppImage(this.path, {super.key, this.fit = BoxFit.cover});

  final String path;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final isNetwork = path.startsWith('http');

    return isNetwork
        ? Image.network(
            path,
            fit: fit,
            errorBuilder: (_, error, _) {
              debugPrint('Image failed: $path -> $error');
              return const _Placeholder();
            },
          )
        : Image.asset(
            path,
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
