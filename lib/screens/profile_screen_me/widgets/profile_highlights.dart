/*
 The row under the header: the round "New" button followed by the user's
 highlights (round picture with a gradient ring and a label). It scrolls
 sideways. The parent passes the highlights list, so an empty list shows only
 the New button (new user). showNewButton false hides the New button (used on
 another user's profile).
*/
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

class ProfileHighlightsRow extends StatelessWidget {
  const ProfileHighlightsRow({
    super.key,
    this.highlights = const [],
    this.onNewTap,
    this.onHighlightTap,
    this.showNewButton = true,
  });

  final List<ProfileHighlight> highlights;
  final VoidCallback? onNewTap;
  final ValueChanged<ProfileHighlight>? onHighlightTap;
  final bool showNewButton;

  @override
  Widget build(BuildContext context) {
    // Text here follows the phone setting, up to 1.3x.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Builder(builder: _buildRow),
    );
  }

  Widget _buildRow(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;
    // 0 for small and default text.
    final extraHeight =
        (MediaQuery.textScalerOf(context).scale(12) - 12).clamp(0.0, 8.0) * 1.5;

    return SizedBox(
      height: (isDesktop ? 136 : 92) + extraHeight,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        itemCount: highlights.length + (showNewButton ? 1 : 0),
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          if (showNewButton && index == 0) {
            return _Bubble(
              label: 'New',
              onTap: onNewTap,
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.pin_chip_back,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: AppColors.black, size: 26),
              ),
            );
          }
          final item = highlights[showNewButton ? index - 1 : index];
          return _Bubble(
            label: item.label,
            onTap: () => onHighlightTap?.call(item),
            child: ClipOval(child: AppImage(item.imagePath)),
          );
        },
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.label, required this.child, this.onTap});

  final String label;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;
    final size = isDesktop ? 96.0 : 60.0;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size + 4,
        child: Column(
          children: [
            Container(
              width: size,
              height: size,
              padding: const EdgeInsets.all(2.5),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.button, AppColors.primary2],
                ),
              ),
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                  color: AppColors.offWhite,
                  shape: BoxShape.circle,
                ),
                child: child,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.black,
                fontSize: isDesktop ? 14 : 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
