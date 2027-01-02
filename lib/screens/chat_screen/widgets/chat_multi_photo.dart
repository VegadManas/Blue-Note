import 'package:bluenote/screens/chat_screen/widgets/chat_message_bubble.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/share_sheet.dart';
import 'package:material_ui/material_ui.dart';

/// Photo stack. Swipe sideways to change the front photo, tap to open it.
class ChatMultiPhoto extends StatefulWidget {
  const ChatMultiPhoto({super.key, required this.images, required this.onTap});

  final List<String> images;
  final ValueChanged<int> onTap; // index of the front photo

  @override
  State<ChatMultiPhoto> createState() => _ChatMultiPhotoState();
}

class _ChatMultiPhotoState extends State<ChatMultiPhoto> {
  int _index = 0;
  double _drag = 0; // how far the finger has moved

  void _onDragEnd(DragEndDetails details) {
    final speed = details.primaryVelocity ?? 0;
    var step = 0;
    if (_drag < -40 || speed < -300) step = 1; // swipe left: next
    if (_drag > 40 || speed > 300) step = -1; // swipe right: previous

    setState(() {
      _index = (_index + step).clamp(0, widget.images.length - 1);
      _drag = 0;
    });
  }

  // depth 0 is the front card, 1 and 2 peek out behind it.
  Widget _card(int depth) {
    final image = widget.images[(_index + depth) % widget.images.length];
    final top = depth * 5.5;

    return AnimatedPositioned(
      key: ValueKey(image),
      duration: const Duration(milliseconds: 200),
      right: depth == 0 ? -_drag.clamp(-60.0, 60.0) : depth * 15.0,
      top: top,
      width: 175,
      height: 239 - top * 2,
      child: AnimatedRotation(
        duration: const Duration(milliseconds: 200),
        turns: depth * -0.008,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: AppImage(image),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.images.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        ChatLabel('You sent $count photos'),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ChatCircleButton(
              onTap: () => showShareSheet(context, widget.images[_index]),
            ),
            GestureDetector(
              onTap: () => widget.onTap(_index),
              onHorizontalDragUpdate: (d) =>
                  setState(() => _drag += d.delta.dx),
              onHorizontalDragEnd: _onDragEnd,
              child: SizedBox(
                width: 217,
                height: 239,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Back cards first, so the front card is painted last.
                    for (var depth = count.clamp(0, 3) - 1; depth >= 0; depth--)
                      _card(depth),
                    Positioned(
                      right: 20,
                      top: 14,
                      child: Text(
                        '${_index + 1} / $count',
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
