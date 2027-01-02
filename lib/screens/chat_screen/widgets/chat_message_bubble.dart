import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bluenote/widgets/app_image.dart';

/// Places a message left or right. Incoming messages keep room for the avatar.
class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({
    super.key,
    required this.isMine,
    required this.child,
    this.avatar,
  });

  final bool isMine;
  final Widget child;
  final String? avatar;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: isMine
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (!isMine) ...[
          SizedBox.square(
            dimension: 28,
            child: avatar == null ? null : ClipOval(child: AppImage(avatar!)),
          ),
          const SizedBox(width: 8),
        ],
        Flexible(child: child),
      ],
    );
  }
}

class ChatTextBubble extends StatelessWidget {
  const ChatTextBubble({
    super.key,
    required this.text,
    required this.isMine,
    this.quote,
  });

  final String text;
  final bool isMine;
  final String? quote;

  @override
  Widget build(BuildContext context) {
    const big = Radius.circular(22);
    const small = Radius.circular(8);
    final bubble = Container(
      constraints: const BoxConstraints(maxWidth: 280),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isMine ? null : const Color(0xFFF6EAF9),
        gradient: isMine
            ? const LinearGradient(
                colors: [AppColors.primary, AppColors.primary2],
              )
            : null,
        borderRadius: BorderRadius.only(
          topLeft: big,
          topRight: big,
          bottomLeft: isMine ? big : small,
          bottomRight: isMine ? small : big,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isMine ? AppColors.white : const Color(0xFF1F1A24),
          fontSize: 14,
          height: 1.43,
        ),
      ),
    );
    if (quote == null) return bubble;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const ChatLabel('You replied'),
        IntrinsicHeight(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                child: Container(
                  constraints: const BoxConstraints(minWidth: 282),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6EAF9),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(
                    quote!,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const SizedBox(
                width: 4,
                child: ColoredBox(color: Color(0xB3F6EAF9)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        bubble,
      ],
    );
  }
}

/// Small white caption such as "You sent a photo".
class ChatLabel extends StatelessWidget {
  const ChatLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.white, fontSize: 12),
      ),
    );
  }
}

/// Round button beside photos and reels.
class ChatCircleButton extends StatelessWidget {
  const ChatCircleButton({super.key, this.icon, this.onTap});

  final IconData? icon; // null shows the app's share icon
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: const BoxDecoration(
          color: Color(0xFFF6EAF9),
          shape: BoxShape.circle,
        ),
        child: icon != null
            ? Icon(icon, size: 18, color: const Color(0xFF1F1A24))
            : Center(
                child: SvgPicture.asset(
                  'assets/icons/share.svg',
                  width: 18,
                  height: 18,
                  colorFilter: const ColorFilter.mode(
                    Color(0xFF1F1A24),
                    BlendMode.srcIn,
                  ),
                ),
              ),
      ),
    );
  }
}
