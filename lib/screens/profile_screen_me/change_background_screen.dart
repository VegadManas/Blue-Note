import 'package:bluenote/theme/app_size.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// UI only: tapping a picture previews it. Nothing is passed or saved.
class ChangeBackgroundScreen extends StatefulWidget {
  const ChangeBackgroundScreen({super.key});

  @override
  State<ChangeBackgroundScreen> createState() => _ChangeBackgroundScreenState();
}

class _ChangeBackgroundScreenState extends State<ChangeBackgroundScreen> {
  static const _purple = Color(0xFF7A00CC);
  static const _text = Color(0xFF1F1A29);

  // Change the order or paths here to match your pictures.
  static const _images = [
    'assets/images/posts/post_2.jpg',
    'assets/images/posts/post_10.jpg',
    'assets/images/posts/post_1.jpg',
    'assets/images/posts/post_12.jpg',
    'assets/images/posts/post_3.jpg',
    'assets/images/posts/post_4.jpg',
    'assets/images/posts/post_5.jpg',
    'assets/images/posts/post_6.jpg',
    'assets/images/posts/post_7.jpg',
    'assets/images/posts/post_8.jpg',
    'assets/images/posts/post_9.jpg',
  ];

  String _selected = _images.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7FF),
      body: SafeArea(
        // Keeps the screen from stretching on PC.
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                AppHeader(
                  title: 'Recents',
                  titleColor: _text,
                  titleSize: AppSizes.appBarSubtitle,
                  titleWeight: FontWeight.w700,
                  height: 50,

                  leading: IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(Icons.close, color: _text),
                  ),

                  titleTrailing: const Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: _text,
                  ),

                  actionText: 'Apply',
                  onActionTap: () => Get.back(),
                ),
                // The whole page below the header scrolls.
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(child: _preview()),
                      SliverToBoxAdapter(child: _galleryTitle()),
                      _gallery(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _preview() {
    return SizedBox(
      height: 225,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppImage(_selected),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Color(0xAA000000)],
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 16,
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const ClipOval(
                    child: AppImage('assets/images/profiles/profile_1.jpg'),
                  ),
                ),
                const SizedBox(width: 8),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Linnea',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Tokyo · Visual Designer',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _galleryTitle() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              'Device Gallery',
              style: TextStyle(
                color: _text,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: 8),
          Flexible(
            child: Text(
              'Tap to set cover',
              textAlign: TextAlign.end,
              style: TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _gallery() {
    return SliverGrid.count(
      crossAxisCount: 3,
      mainAxisSpacing: 1.5,
      crossAxisSpacing: 1.5,
      children: [_takePicture(), for (final image in _images) _tile(image)],
    );
  }

  Widget _takePicture() {
    return InkWell(
      onTap: () {}, // Open the camera here later.
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white,
            child: Icon(Icons.photo_camera_outlined, color: _text),
          ),
          const SizedBox(height: 6),
          Text(
            'Take Picture',
            textAlign: TextAlign.center,
            textScaler: MediaQuery.textScalerOf(context)
                .clamp(maxScaleFactor: 1.3),
            style: const TextStyle(color: _text, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _tile(String image) {
    final isSelected = image == _selected;

    return GestureDetector(
      onTap: () => setState(() => _selected = image),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppImage(image),
          if (isSelected) ...[
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: _purple, width: 2),
              ),
            ),
            const Positioned(
              top: 6,
              right: 6,
              child: CircleAvatar(
                radius: 11,
                backgroundColor: _purple,
                child: Icon(Icons.check, size: 14, color: Colors.white),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
