import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

enum MessageAction {
  reply,
  sticker,
  forward,
  copy,
  translate,
  pin,
  unsend,
  delete,
  report,
  saveReply,
  more,
}

const _dark = Color(0xFF4A474F);
const _red = Color(0xFFFF4D4D);
const _menuWidth = 150.0;

const _items = <MessageAction, (String, IconData?)>{
  MessageAction.reply: ('Reply', Icons.undo),
  MessageAction.sticker: ('Add sticker', Icons.emoji_emotions_outlined),
  MessageAction.forward: ('Forward', null), // uses share.svg
  MessageAction.copy: ('Copy', Icons.content_copy),
  MessageAction.translate: ('Translate', Icons.translate),
  MessageAction.pin: ('Pin', Icons.push_pin_outlined),
  MessageAction.unsend: ('Unsend', Icons.undo),
  MessageAction.delete: ('Delete for you', Icons.delete_outline),
  MessageAction.report: ('Report', Icons.report_outlined),
  MessageAction.saveReply: ('Save reply', Icons.star_border),
  MessageAction.more: ('More', Icons.more_horiz),
};

/// Reaction bar and menu around [target] (the message row on screen).
Future<MessageAction?> showMessageOptions(
  BuildContext context, {
  required Rect target,
  required bool isMine,
  required String time,
  required ValueChanged<String> onReact, // emoji, or '+'
}) {
  return showGeneralDialog<MessageAction>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close message options',
    barrierColor: Colors.transparent,
    pageBuilder: (_, _, _) =>
        _Options(target: target, isMine: isMine, time: time, onReact: onReact),
  );
}

class _Options extends StatefulWidget {
  const _Options({
    required this.target,
    required this.isMine,
    required this.time,
    required this.onReact,
  });

  final ValueChanged<String> onReact;
  final Rect target;
  final bool isMine;
  final String time;

  @override
  State<_Options> createState() => _OptionsState();
}

class _OptionsState extends State<_Options> {
  bool _showMore = false;

  List<MessageAction> get _main => widget.isMine
      ? const [
          MessageAction.reply,
          MessageAction.forward,
          MessageAction.copy,
          MessageAction.translate,
          MessageAction.pin,
          MessageAction.unsend,
          MessageAction.more,
        ]
      : const [
          MessageAction.reply,
          MessageAction.sticker,
          MessageAction.forward,
          MessageAction.delete,
          MessageAction.report,
          MessageAction.more,
        ];

  List<MessageAction> get _extra => widget.isMine
      ? const [
          MessageAction.delete,
          MessageAction.saveReply,
          MessageAction.sticker,
        ]
      : const [MessageAction.copy, MessageAction.translate, MessageAction.pin];

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final safe = MediaQuery.paddingOf(context);
    final target = widget.target;
    const barHeight = 65.0;
    final menuHeight = 42.0 + _main.length * 32;

    // Bar above the message, menu below. Both are kept on the screen.
    final lowest = screen.height - safe.bottom - menuHeight - 8;
    final highest = safe.top + 8;
    var barTop = target.top - barHeight - 8;
    if (barTop > lowest - barHeight - 8) barTop = lowest - barHeight - 8;
    if (barTop < highest) barTop = highest;
    var menuTop = target.bottom + 8;
    if (menuTop > lowest) menuTop = lowest;
    if (menuTop < barTop + barHeight + 8) menuTop = barTop + barHeight + 8;

    // Received: aligned left. Mine: aligned right.
    Positioned place(double top, double inset, Widget child) => Positioned(
      top: top,
      left: widget.isMine ? null : target.left + inset,
      right: widget.isMine ? screen.width - target.right + inset : null,
      child: child,
    );

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.pop(context),
            ),
          ),
          place(barTop, 0, _reactionBar()),
          place(menuTop, 0, _menu(_main)),
          if (_showMore)
            place(
              menuTop + (widget.isMine ? 63 : 42),
              _menuWidth + 12,
              _menu(_extra),
            ),
        ],
      ),
    );
  }

  Widget _reaction(String emoji) {
    return InkResponse(
      radius: 22,
      onTap: () {
        Navigator.pop(context);
        widget.onReact(emoji);
      },
      child: emoji == '+'
          ? const Icon(Icons.add, color: Colors.white, size: 26)
          : Text(emoji, style: const TextStyle(fontSize: 22)),
    );
  }

  Widget _reactionBar() {
    return Container(
      width: 318,
      height: 65,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
      decoration: BoxDecoration(
        color: _dark,
        borderRadius: BorderRadius.circular(33),
      ),
      child: Column(
        children: [
          const Text(
            'Tap or hold to super react',
            style: TextStyle(color: Colors.white, fontSize: 8),
          ),
          const SizedBox(height: 7),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final emoji in const [
                '❤️',
                '👍',
                '😊',
                '🔥',
                '⭐',
                '🎉',
                '+',
              ])
                _reaction(emoji),
            ],
          ),
        ],
      ),
    );
  }

  Widget _menu(List<MessageAction> actions) {
    return Container(
      width: _menuWidth,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: _dark,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
            child: Text(
              widget.time,
              style: const TextStyle(color: Colors.white, fontSize: 9),
            ),
          ),
          for (final action in actions) _row(action),
        ],
      ),
    );
  }

  Widget _row(MessageAction action) {
    final (label, icon) = _items[action]!;
    final color =
        action == MessageAction.report || action == MessageAction.unsend
        ? _red
        : Colors.white;

    return InkWell(
      onTap: () {
        if (action == MessageAction.more) {
          setState(() => _showMore = !_showMore);
        } else {
          Navigator.pop(context, action);
        }
      },
      child: SizedBox(
        height: 32,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              if (icon != null)
                Icon(icon, size: 18, color: color)
              else
                SvgPicture.asset(
                  'assets/icons/share.svg',
                  width: 18,
                  height: 18,
                  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(color: color, fontSize: 14),
                ),
              ),
              if (action == MessageAction.more)
                const Icon(Icons.chevron_right, size: 18, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
