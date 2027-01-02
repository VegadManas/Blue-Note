import 'package:bluenote/screens/chat_screen/widgets/attachment_menu.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_gradient.dart';
import 'package:bluenote/screens/chat_screen/widgets/sticker_gif_panel.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

enum _Selected { photos, emoji }

class ChatInputBar extends StatefulWidget {
  const ChatInputBar({
    super.key,
    required this.onSend,
    required this.onPhotos,
    this.onCamera,
    this.onAttachment,
  });

  final ValueChanged<String> onSend;

  /// Opens the photo picker. Completes when the picker closes.
  final Future<void> Function() onPhotos;
  final VoidCallback? onCamera;
  final ValueChanged<ChatAttachment>? onAttachment;

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _controller = TextEditingController();
  _Selected? _selected;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
  }

  void _hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

  void _closePanel() {
    if (_selected == _Selected.emoji) setState(() => _selected = null);
  }

  Future<void> _openPhotos() async {
    _hideKeyboard();
    setState(() => _selected = _Selected.photos);
    await widget.onPhotos();
    if (mounted && _selected == _Selected.photos) {
      setState(() => _selected = null);
    }
  }

  void _toggleEmoji() {
    _hideKeyboard();
    setState(
      () => _selected = _selected == _Selected.emoji ? null : _Selected.emoji,
    );
  }

  Future<void> _openMenu(BuildContext anchor) async {
    _closePanel();
    final option = await showAttachmentMenu(anchor);
    if (option != null && mounted) widget.onAttachment?.call(option);
  }

  Widget _icon(String asset, {VoidCallback? onTap, bool selected = false}) {
    final icon = SvgPicture.asset(asset, width: 21, height: 21);

    return IconButton(
      onPressed: onTap ?? () {},
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      icon: selected
          ? Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white,
              ),
              child: ChatGradient(child: icon),
            )
          : icon,
    );
  }

  Widget _bar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 8),
      padding: const EdgeInsets.fromLTRB(8, 0, 4, 0),
      constraints: const BoxConstraints(minHeight: 46),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EAF9),
        border: Border.all(color: AppColors.chipBorder),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onCamera,
            child: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: ChatGradient.gradient,
              ),
              child: SvgPicture.asset(
                'assets/icons/camera-01.svg',
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.white,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              onTap: _closePanel,
              onTapOutside: (_) => _hideKeyboard(),
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _send(),
              style: const TextStyle(color: AppColors.black, fontSize: 14),
              decoration: const InputDecoration(
                isDense: true,
                filled: false,
                hintText: 'Message...',
                hintStyle: TextStyle(color: AppColors.muted, fontSize: 14),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
              ),
            ),
          ),
          ValueListenableBuilder(
            valueListenable: _controller,
            builder: (_, value, _) => value.text.trim().isEmpty
                ? Row(
                    children: [
                      _icon('assets/icons/chat/mic_icon.svg'),
                      _icon(
                        'assets/icons/chat/photos_icon.svg',
                        onTap: _openPhotos,
                        selected: _selected == _Selected.photos,
                      ),
                      _icon(
                        'assets/icons/chat/emoji_icon.svg',
                        onTap: _toggleEmoji,
                        selected: _selected == _Selected.emoji,
                      ),
                      Builder(
                        builder: (anchor) => _icon(
                          'assets/icons/chat/highlight_icon.svg',
                          onTap: () => _openMenu(anchor),
                        ),
                      ),
                    ],
                  )
                : IconButton(
                    onPressed: _send,
                    icon: const Icon(Icons.send, color: AppColors.button),
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final panelOpen = _selected == _Selected.emoji;

    // The system back button closes the panel before leaving the chat.
    return PopScope(
      canPop: !panelOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closePanel();
      },
      child: TapRegion(
        onTapOutside: (_) => _closePanel(),
        // Taps on the bar and panel keep the keyboard open.
        child: TextFieldTapRegion(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _bar(),
              if (panelOpen) StickerGifPanel(onClose: _closePanel),
            ],
          ),
        ),
      ),
    );
  }
}
