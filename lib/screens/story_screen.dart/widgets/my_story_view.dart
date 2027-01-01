// "Your story" layout: full screen photo, header on top, actions at the bottom.
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/avatar_stack.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class MyStoryView extends StatelessWidget {
  const MyStoryView({
    super.key,
    required this.progressBars,
    required this.story,
    required this.avatar,
    required this.viewers,
    required this.onNameTap,
    required this.onClose,
    required this.onSeenByTap,
    required this.onHighlight,
    required this.onShare,
    required this.onMore,
  });

  final Widget progressBars;
  final Widget story;
  final String avatar;
  final List<String> viewers;
  final VoidCallback onNameTap;
  final VoidCallback onClose;
  final VoidCallback onSeenByTap;
  final VoidCallback onHighlight;
  final VoidCallback onShare;
  final VoidCallback onMore;

  static const _white = TextStyle(color: AppColors.white, fontSize: 12);

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        story,
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: _shade(
            Alignment.topCenter,
            Column(children: [progressBars, _header()]),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: _shade(Alignment.bottomCenter, _footer()),
        ),
      ],
    );
  }

  // Dark fade so white text stays readable on any photo.
  Widget _shade(Alignment from, Widget child) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: from,
        end: -from,
        colors: [
          AppColors.black.withValues(alpha: 0.6),
          AppColors.black.withValues(alpha: 0),
        ],
      ),
    ),
    child: child,
  );

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 16),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onNameTap,
              child: Row(
                children: [
                  ClipOval(
                    child: SizedBox.square(
                      dimension: 36,
                      child: AppImage(avatar),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text.rich(
                          TextSpan(
                            text: 'Your story  ',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                            children: [
                              TextSpan(
                                text: '1h',
                                style: TextStyle(fontWeight: FontWeight.w400),
                              ),
                            ],
                          ),
                        ),
                        Text('Shibuya Dusk · Tokyo', style: _white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: onClose,
            icon: const Icon(Icons.close, color: AppColors.white),
          ),
        ],
      ),
    );
  }

  Widget _footer() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 15,
                  color: AppColors.link,
                ),
                SizedBox(width: 3),
                Text('SHIBUYA, TOKYO', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Blue hour reflections from the rooftop studio.',
            style: TextStyle(color: AppColors.white, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              InkWell(
                onTap: onSeenByTap,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Row(
                    children: [
                      AvatarStack(avatars: viewers, size: 24, overlap: 14),
                      const SizedBox(width: 8),
                      const Text(
                        'Seen by 42',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              _action(
                const Icon(
                  Icons.add_circle_outline,
                  size: 24,
                  color: AppColors.white,
                ),
                'Highlight',
                onHighlight,
              ),
              _action(
                SvgPicture.asset(
                  'assets/icons/share.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
                'Share',
                onShare,
              ),
              _action(
                const Icon(Icons.more_horiz, size: 24, color: AppColors.white),
                'More',
                onMore,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _action(Widget icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 60,
        child: Column(
          children: [
            SizedBox(height: 24, child: Center(child: icon)),
            const SizedBox(height: 4),
            Text(label, style: _white),
          ],
        ),
      ),
    );
  }
}
