/*
 Comments bottom sheet. Opens at 50% height, drags up to 100%, and closes when
 dragged down. Emoji row and text box stay at the bottom, above the keyboard.
 A post with no comments shows "No comments yet".
 Open it with showCommentsSheet(context, postId).
*/
import 'package:bluenote/models/post_comment.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/comment_tile.dart';
import 'package:bluenote/screens/reels_post_screen/widgets/comments_data.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// openKeyboard: true starts typing right away.
Future<void> showCommentsSheet(
  BuildContext context,
  String postId, {
  bool openKeyboard = false,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true, // 100% stops below the status bar
    enableDrag: false, // dragging is handled by the sheet itself
    backgroundColor: AppColors.white.withValues(alpha: 0),
    builder: (_) => _CommentsSheet(postId: postId, openKeyboard: openKeyboard),
  );
}

class _CommentsSheet extends StatefulWidget {
  const _CommentsSheet({required this.postId, required this.openKeyboard});

  final String postId;
  final bool openKeyboard;

  @override
  State<_CommentsSheet> createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<_CommentsSheet> {
  static const _emojis = ['❤️', '🎉', '🔥', '✨', '😊', '⭐', '👍'];

  // Opening height, as a part of the available height.
  static const double _initialSize = 0.7;

  final _sheet = DraggableScrollableController();
  final _input = TextEditingController();
  final _focus = FocusNode();
  ScrollController? _list;

  late final List<PostComment> _comments = commentsFor(widget.postId);

  @override
  void initState() {
    super.initState();
    // Typing: open the sheet fully, so the comments stay visible.
    _focus.addListener(() {
      if (_focus.hasFocus && _sheet.isAttached) {
        _sheet.animateTo(
          1,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _sheet.dispose();
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  // Puts text where the cursor is (emoji or @).
  void _insert(String text) {
    final value = _input.value;
    final selection = value.selection;
    final start = selection.isValid ? selection.start : value.text.length;
    final end = selection.isValid ? selection.end : value.text.length;

    _input.value = TextEditingValue(
      text: value.text.replaceRange(start, end, text),
      selection: TextSelection.collapsed(offset: start + text.length),
    );
  }

  void _reply(PostComment comment) {
    _input.clear();
    _insert('@${comment.userName} ');
    _focus.requestFocus();
  }

  void _send() {
    final text = _input.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _comments.insert(
        0,
        PostComment(
          userName: 'you',
          avatar: 'assets/images/profiles/defult_profile_1.png',
          text: text,
        ),
      );
    });
    _input.clear();
    if (_list?.hasClients ?? false) _list!.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    // Low screens (landscape) can't be dragged as small before closing.
    final low = MediaQuery.sizeOf(context).height < 500;

    return Padding(
      // Lifts the sheet above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: DraggableScrollableSheet(
        controller: _sheet,
        expand: false,
        initialChildSize: _initialSize,
        minChildSize: low ? 0.4 : 0.25,
        maxChildSize: 1,
        snap: true,
        snapSizes: const [_initialSize],
        builder: (context, scrollController) {
          _list = scrollController;

          return Material(
            color: AppColors.storyBar,
            clipBehavior: Clip.antiAlias,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            child: LayoutBuilder(
              builder: (_, constraints) => Column(
                children: [
                  Expanded(child: _buildList(scrollController)),
                  // Hidden when there is very little room.
                  if (constraints.maxHeight > 260) _buildEmojiRow(),
                  _buildInput(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildList(ScrollController controller) {
    return CustomScrollView(
      controller: controller,
      physics: const ClampingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        // The handle stays on top. Drag it to resize the sheet.
        PinnedHeaderSliver(
          child: Container(
            height: 24,
            color: AppColors.storyBar,
            alignment: Alignment.center,
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ),
        if (_comments.isEmpty)
          // Fills the space left, so the sheet keeps its size and still drags.
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Text(
                'No comments yet',
                style: TextStyle(color: AppColors.hint, fontSize: 14),
              ),
            ),
          )
        else
          SliverList.builder(
            itemCount: _comments.length,
            itemBuilder: (_, index) {
              final comment = _comments[index];

              return CommentTile(
                comment: comment,
                onLike: () =>
                    setState(() => comment.isLiked = !comment.isLiked),
                onReply: () => _reply(comment),
              );
            },
          ),
      ],
    );
  }

  Widget _buildEmojiRow() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.white.withValues(alpha: 0.15)),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final emoji in _emojis)
            Flexible(
              child: InkWell(
                onTap: () => _insert(emoji),
                customBorder: const CircleBorder(),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.06),
                    shape: BoxShape.circle,
                  ),
                  // Stays inside the circle even with large fonts.
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: FittedBox(child: Text(emoji)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInput() {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.2)),
    );

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: TextField(
          controller: _input,
          focusNode: _focus,
          autofocus: widget.openKeyboard,
          textInputAction: TextInputAction.send,
          // Sends and keeps the keyboard open.
          onEditingComplete: _send,
          cursorColor: AppColors.white,
          style: const TextStyle(color: AppColors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Say something...',
            hintStyle: const TextStyle(color: AppColors.hint, fontSize: 14),
            isDense: true,
            filled: true,
            fillColor: AppColors.white.withValues(alpha: 0.08),
            enabledBorder: border,
            focusedBorder: border,
            prefixIcon: const Icon(
              Icons.edit_outlined,
              size: 20,
              color: AppColors.white,
            ),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _inputIcon(Icons.alternate_email, () {
                  _insert('@');
                  _focus.requestFocus();
                }),
                _inputIcon(Icons.sentiment_satisfied_alt, _focus.requestFocus),
                _inputIcon(Icons.image_outlined, () {}), // TODO: pick a picture
                _inputIcon(Icons.send, _send),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputIcon(IconData icon, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      visualDensity: VisualDensity.compact,
      icon: Icon(icon, size: 20, color: AppColors.white),
    );
  }
}
