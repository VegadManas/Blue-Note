// Someone else's story: photo, name on top, message box and buttons below.
import 'dart:math' as math;

import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class OtherStoryView extends StatelessWidget {
  const OtherStoryView({
    super.key,
    required this.progressBars,
    required this.story,
    required this.name,
    required this.avatar,
    required this.liked,
    required this.messageFocus,
    required this.messageController,
    required this.onProfileTap,
    required this.onClose,
    required this.onSend,
    required this.onLike,
    required this.onShare,
    required this.onMore,
  });

  final Widget progressBars;
  final Widget story;
  final String name;
  final String avatar;
  final bool liked;
  final FocusNode messageFocus;
  final TextEditingController messageController;
  final VoidCallback onProfileTap;
  final VoidCallback onClose;
  final ValueChanged<String> onSend;
  final VoidCallback onLike;
  final VoidCallback onShare;
  final VoidCallback onMore;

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
              onTap: onProfileTap,
              child: Row(
                children: [
                  ClipOval(
                    child: SizedBox.square(
                      dimension: 36,
                      child: AppImage(avatar),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$name  2h',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Text(
                          'Aoyama Roastery · Tokyo',
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 12,
                          ),
                        ),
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
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.5)),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 32, 8, 12),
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
                Text('AOYAMA, TOKYO', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Morning iced matcha before the rain started.',
            style: TextStyle(color: AppColors.white, fontSize: 14),
          ),
          const SizedBox(height: 16),
          // Message box, then heart, share and more in one row.
          Row(
            children: [
              Expanded(
                child: TextField(
                  focusNode: messageFocus,
                  controller: messageController,
                  textInputAction: TextInputAction.send,
                  onSubmitted: onSend,
                  onTapOutside: (_) => messageFocus.unfocus(),
                  style: const TextStyle(color: AppColors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Send message',
                    hintStyle: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    enabledBorder: border,
                    focusedBorder: border,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              HeartButton(liked: liked, onTap: onLike),
              IconButton(
                onPressed: onShare,
                icon: SvgPicture.asset(
                  'assets/icons/share.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              IconButton(
                onPressed: onMore,
                icon: const Icon(Icons.more_horiz, color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Heart that bounces and sends a second heart floating up when liked.
class HeartButton extends StatefulWidget {
  const HeartButton({super.key, required this.liked, required this.onTap});

  final bool liked;
  final VoidCallback onTap;

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton>
    with SingleTickerProviderStateMixin {
  late final _animation = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  void _tap() {
    // Animate only when liking, not when removing the like.
    if (!widget.liked) _animation.forward(from: 0);
    widget.onTap();
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.liked ? AppColors.likePink : AppColors.white;

    return AnimatedBuilder(
      animation: _animation,
      builder: (_, _) {
        final t = _animation.value;
        // Grows and comes back during the first half.
        final scale = 1 + 0.45 * math.sin(math.pi * math.min(t * 2, 1));

        return Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            IconButton(
              onPressed: _tap,
              icon: Transform.scale(
                scale: scale,
                child: Icon(
                  widget.liked ? Icons.favorite : Icons.favorite_border,
                  color: color,
                ),
              ),
            ),
            if (_animation.isAnimating)
              Positioned(
                bottom: 20 + 90 * t,
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 1 - t,
                    child: Icon(
                      Icons.favorite,
                      size: 24 + 20 * t,
                      color: AppColors.likePink,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
