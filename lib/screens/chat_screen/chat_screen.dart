import 'package:bluenote/models/chat_message.dart';
import 'package:bluenote/models/post_items.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/chat_screen/widgets/reject_reason_dialog.dart';
import 'package:bluenote/screens/chat_screen/join_pulse_screen/join_pulse_screen.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_header.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_input_bar.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_message_bubble.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_multi_photo.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_photo_message.dart';
import 'package:bluenote/screens/chat_screen/widgets/chat_video_message.dart';
import 'package:bluenote/screens/chat_screen/widgets/media_picker_sheet.dart';
import 'package:bluenote/screens/chat_screen/widgets/message_action_sheets.dart';
import 'package:bluenote/screens/chat_screen/widgets/message_options_overlay.dart';
import 'package:bluenote/screens/chat_screen/widgets/pulse_invitation_card.dart';
import 'package:bluenote/screens/chat_screen/widgets/video_call_tile.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/share_sheet.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Get.arguments: {'name': String, 'avatar': String}
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  static const _myAvatar = 'assets/images/profiles/profile_1.jpg';

  late final String _name;
  late final String _avatar;

  // Static, so it survives leaving the chat. Cleared when the app restarts.
  static final Set<String> _joinedPulses = {};

  // null: both result examples show, as in the design. After a tap: only one.
  bool? _accepted;

  // Long-press state, kept only while the screen is open.
  ChatMessage? _selected;
  ChatMessage? _replyingTo;
  final Set<ChatMessage> _pinned = {};
  final Set<ChatMessage> _saved = {};
  final Set<ChatMessage> _translated = {};
  final Map<ChatMessage, String> _stickers = {};
  final Map<ChatMessage, String> _reactions = {};
  final Map<ChatMessage, GlobalKey> _keys = {}; // used to scroll to a message

  final List<ChatMessage> _messages = [
    const ChatMessage(
      ChatType.text,
      isMine: true,
      text: 'Are we still meeting at the\nDaikanyama cafe at 4?',
    ),
    const ChatMessage(
      ChatType.text,
      showAvatar: true,
      text: 'Yes! Already grabbed a window table\nnear the plants.',
    ),
    const ChatMessage(
      ChatType.text,
      isMine: true,
      quote: 'Already grabbed a window\ntable near the plants.',
      text: 'Perfect, bringing my film camera too.',
    ),
    const ChatMessage(
      ChatType.photo,
      isMine: true,
      text: '4:12 PM',
      images: ['assets/images/posts/post_1.jpg'],
    ),
    const ChatMessage(ChatType.timestamp, text: 'TODAY, 4:18 PM'),
    const ChatMessage(
      ChatType.reel,
      isMine: true,
      images: ['assets/images/posts/video6.jpg'],
      user: 'kenji.film',
      userImage: 'assets/images/profiles/profile_2.jpg',
      duration: '0:19',
      verified: true,
    ),
    const ChatMessage(
      ChatType.text,
      showAvatar: true,
      text: "Love this lighting! Let's shoot\nsomething similar tonight.",
    ),
    const ChatMessage(
      ChatType.photos,
      isMine: true,
      images: [
        'assets/images/posts/post_2.jpg',
        'assets/images/posts/post_1.jpg',
        'assets/images/posts/post_6.jpg',
        'assets/images/posts/post_4.jpg',
      ],
    ),
    const ChatMessage(
      ChatType.text,
      isMine: true,
      text: 'Here are the 4 frames from Shibuya\nwalk + 2 reels below!',
    ),
    const ChatMessage(
      ChatType.reel,
      isMine: true,
      images: ['assets/images/posts/post_8.jpg'],
      user: 'sara.studio',
      userImage: 'assets/images/profiles/profile_1.jpg',
      duration: '0:15',
      reaction: '😊',
    ),
    const ChatMessage(ChatType.timestamp, text: 'TUE, 8:23 PM'),
    const ChatMessage(
      ChatType.reel,
      isMine: true,
      images: ['assets/images/posts/post_9.jpg'],
      user: 'linnea.kyoto',
      userImage: 'assets/images/profiles/profile_3.jpg',
      duration: '0:24',
      verified: true,
    ),
    const ChatMessage(
      ChatType.text,
      showAvatar: true,
      text: 'That gallery reel is so clean, saving it!',
    ),
    const ChatMessage(ChatType.invite, showAvatar: true),
    const ChatMessage(ChatType.accepted, isMine: true),
    const ChatMessage(ChatType.rejected, isMine: true),
    const ChatMessage(ChatType.timestamp, text: 'TODAY, 4:18 PM'),
    const ChatMessage(ChatType.callStarted, isMine: true, text: '11:02 am'),
    const ChatMessage(ChatType.callEnded, isMine: true, text: '11:30 am'),
    const ChatMessage(ChatType.callStarted, text: '11:02 am'),
    const ChatMessage(ChatType.callEnded, showAvatar: true, text: '11:30 am'),
    const ChatMessage(ChatType.audioStarted, isMine: true, text: '11:45 am'),
    const ChatMessage(ChatType.audioEnded, isMine: true, text: '11:52 am'),
  ];

  @override
  void initState() {
    super.initState();
    // Arguments are null after a web restart or when the URL is opened directly.
    final args = Get.arguments as Map? ?? const {};
    _name = args['name'] as String? ?? 'Chat';
    _avatar =
        args['avatar'] as String? ?? 'assets/images/profiles/profile_2.jpg';
  }

  void _send(String text) {
    final reply = _replyingTo;
    setState(() {
      _messages.add(
        ChatMessage(
          ChatType.text,
          isMine: true,
          text: text,
          time: _now(),
          replyTo: reply,
          quote: reply == null ? null : '${_sender(reply)}\n${_preview(reply)}',
        ),
      );
      _replyingTo = null;
    });
  }

  String _sender(ChatMessage m) => m.isMine ? 'You' : _name;

  String _preview(ChatMessage m) => switch (m.type) {
    ChatType.text => m.text.replaceAll('\n', ' '),
    ChatType.photo => 'Photo',
    ChatType.photos => '${m.images.length} photos',
    ChatType.reel => 'Reel by ${m.user}',
    ChatType.invite ||
    ChatType.accepted ||
    ChatType.rejected => 'Pulse invitation',
    ChatType.callStarted || ChatType.callEnded => 'Video call',
    ChatType.audioStarted || ChatType.audioEnded => 'Audio call',
    ChatType.timestamp => m.text,
  };

  void _notify(String message) {
    Get.rawSnackbar(message: message, duration: const Duration(seconds: 1));
  }

  void _hideKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

  void _share(ChatMessage m) {
    _hideKeyboard();
    // Text messages have no picture, so the sender's avatar is shown.
    showShareSheet(context, m.images.isEmpty ? _avatar : m.images.first);
  }

  // Scrolls to a message and fades the others for a moment.
  Future<void> _jumpTo(ChatMessage m) async {
    final target = _keys[m]?.currentContext;
    if (target == null) return _notify('Message is no longer available');

    _hideKeyboard();
    setState(() => _selected = m);
    await Scrollable.ensureVisible(
      target,
      alignment: 0.5,
      duration: const Duration(milliseconds: 350),
    );
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (mounted && _selected == m) setState(() => _selected = null);
  }

  // The message that a reply points to.
  ChatMessage? _original(ChatMessage m) {
    if (m.replyTo != null) return m.replyTo;
    // The sample reply has only the quoted words, so search for them.
    final words = m.quote!.replaceAll('\n', ' ');
    for (final other in _messages) {
      if (other != m && other.text.replaceAll('\n', ' ').contains(words))
        return other;
    }
    return null;
  }

  Future<void> _react(ChatMessage m, String emoji) async {
    final picked = emoji == '+' ? await showStickerSheet() : emoji;
    if (picked == null || !mounted) return;

    setState(() {
      // The same emoji again removes the reaction.
      if (_reactions[m] == picked) {
        _reactions.remove(m);
      } else {
        _reactions[m] = picked;
      }
    });
  }

  Future<void> _showOptions(BuildContext itemContext, ChatMessage m) async {
    final box = itemContext.findRenderObject() as RenderBox;
    _hideKeyboard();
    setState(() => _selected = m);

    final action = await showMessageOptions(
      context,
      target: box.localToGlobal(Offset.zero) & box.size,
      isMine: m.isMine,
      time: m.time,
      onReact: (emoji) => _react(m, emoji),
    );

    if (!mounted) return;
    setState(() => _selected = null);

    switch (action) {
      case MessageAction.reply:
        setState(() => _replyingTo = m);
      case MessageAction.forward:
        _share(m);
      case MessageAction.copy:
        if (m.type != ChatType.text) return _notify('No text to copy');
        await Clipboard.setData(ClipboardData(text: m.text));
        _notify('Copied');
      case MessageAction.translate:
        if (m.type != ChatType.text) return _notify('No text to translate');
        setState(() => _translated.add(m));
      case MessageAction.pin:
        setState(() {
          // Pin again to move it to the top bar.
          _pinned.remove(m);
          _pinned.add(m);
        });
      case MessageAction.unsend || MessageAction.delete:
        setState(() {
          _messages.remove(m);
          _pinned.remove(m);
          _reactions.remove(m);
          _keys.remove(m);
          if (_replyingTo == m) _replyingTo = null;
        });
      case MessageAction.report:
        final confirmed = await Get.dialog<bool>(
          AlertDialog(
            title: const Text('Report message?'),
            content: const Text('This is a demo. Nothing will be sent.'),
            actions: [
              TextButton(
                onPressed: () => Get.back(result: false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Get.back(result: true),
                child: const Text('Report'),
              ),
            ],
          ),
        );
        if (confirmed == true) _notify('Message reported');
      case MessageAction.saveReply:
        setState(() => _saved.add(m));
        _notify('Reply saved');
      case MessageAction.sticker:
        final sticker = await showStickerSheet();
        if (sticker != null && mounted) setState(() => _stickers[m] = sticker);
      case MessageAction.more || null:
        break;
    }
  }

  // The message plus long press and its pin, sticker or translation notes.
  Widget _messageItem(ChatMessage m) {
    if (m.type == ChatType.timestamp) return _buildMessage(m);

    final notes = [
      if (_pinned.contains(m)) '📌 Pinned',
      if (_saved.contains(m)) '⭐ Saved',
      if (_translated.contains(m)) 'Translated (demo): ${_preview(m)}',
      if (_stickers[m] != null) _stickers[m]!,
    ];

    return AnimatedOpacity(
      // Fade the others so the selected message stands out.
      opacity: _selected == null || _selected == m ? 1 : 0.35,
      duration: const Duration(milliseconds: 150),
      child: Builder(
        builder: (itemContext) => GestureDetector(
          // Tapping a reply goes to the original message.
          onTap: m.quote == null
              ? null
              : () {
                  final original = _original(m);
                  original == null
                      ? _notify('Message is no longer available')
                      : _jumpTo(original);
                },
          onLongPress: () => _showOptions(itemContext, m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildMessage(m),
              for (final note in notes)
                Padding(
                  padding: EdgeInsets.only(top: 3, left: m.isMine ? 0 : 36),
                  child: Text(
                    note,
                    textAlign: m.isMine ? TextAlign.right : TextAlign.left,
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
    );
  }

  // Latest pinned message under the header.
  Widget _pinnedBar(ChatMessage m) {
    return Material(
      color: AppColors.white,
      child: InkWell(
        onTap: () => _jumpTo(m),
        child: Container(
          height: 40,
          padding: const EdgeInsets.only(left: 16, right: 4),
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.chipBorder)),
          ),
          child: Row(
            children: [
              const Icon(Icons.push_pin, size: 16, color: AppColors.button),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _preview(m),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.black, fontSize: 13),
                ),
              ),
              IconButton(
                tooltip: 'Unpin',
                onPressed: () => setState(() => _pinned.remove(m)),
                icon: const Icon(Icons.close, size: 16, color: AppColors.black),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _replyBar(ChatMessage m) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(14, 6, 4, 6),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Replying to ${_sender(m)}',
                  style: const TextStyle(
                    color: AppColors.button,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  _preview(m),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _replyingTo = null),
            icon: const Icon(Icons.close, size: 18, color: AppColors.black),
          ),
        ],
      ),
    );
  }

  // "11:02 am"
  String _now() {
    final t = DateTime.now();
    final hour = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final minute = t.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${t.hour < 12 ? 'am' : 'pm'}';
  }

  void _addCall(bool isAudio) {
    final type = isAudio ? ChatType.audioStarted : ChatType.callStarted;
    setState(
      () => _messages.add(ChatMessage(type, isMine: true, text: _now())),
    );
  }

  Future<void> _openPulse() async {
    _hideKeyboard();
    if (_joinedPulses.contains(_name)) return _openPulseReels();

    final invited = await Get.to<bool>(
      () => JoinPulseScreen(name: _name.split(' ').first),
      routeName: JoinPulseScreen.route,
    );
    if (invited == true) _joinedPulses.add(_name);
  }

  void _openPulseReels() {
    const reels = [
      ('post_8', 'Live under the violet & sky-blue lights'),
      ('post_9', 'Full set highlights from Shibuya'),
      ('video6', 'Golden hour walk'),
    ];
    Get.toNamed(
      AppRoutes.reelspost,
      arguments: {
        'posts': [
          for (final (image, caption) in reels)
            PostItem(
              id: 'pulse_$image',
              profileImage: 'assets/images/profiles/profile_2.jpg',
              userName: 'Kenji',
              location: '',
              timeAgo: 'now',
              postImage: 'assets/images/posts/$image.jpg',
              likeCount: 12400,
              commentCount: 642,
              favoriteCount: 3840,
              repostCount: 55,
              shareCount: 918,
              commentUserName: 'Kenji',
              commentText: caption,
              hashtags: const ['#BlueHour', '#LiveMusic'],
              songTitle: 'Original Sound · Kenji',
              isReel: true,
            ),
        ],
        'index': 0,
        'pulseNames': '$_name, varshil thakor',
        'pulseAvatars': [_avatar, _myAvatar],
      },
    );
  }

  Future<void> _answerInvite(bool accepted) async {
    if (accepted) return setState(() => _accepted = true);

    _hideKeyboard();
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => const RejectReasonDialog(),
    );
    if (reason == null || !mounted) return; // dismissed: still an invite

    setState(() {
      _accepted = false;
      final i = _messages.indexWhere((m) => m.type == ChatType.rejected);
      final card = ChatMessage(
        ChatType.rejected,
        isMine: true,
        reason: reason.isEmpty ? null : reason,
      );
      if (i == -1) {
        _messages.add(card);
      } else {
        _messages[i] = card;
      }
    });
  }

  Future<void> _pickMedia() async {
    final picked = await showMediaPickerSheet();
    if (picked == null || !mounted) return;

    final photos = [
      for (final item in picked)
        if (!item.isVideo) item.path,
    ];

    setState(() {
      // One photo is a single message, several become a stack.
      if (photos.length == 1) {
        _messages.add(
          ChatMessage(
            ChatType.photo,
            isMine: true,
            text: _now(),
            images: photos,
          ),
        );
      } else if (photos.length > 1) {
        _messages.add(
          ChatMessage(
            ChatType.photos,
            isMine: true,
            text: _now(),
            images: photos,
          ),
        );
      }

      for (final item in picked.where((item) => item.isVideo)) {
        _messages.add(
          ChatMessage(
            ChatType.reel,
            isMine: true,
            images: [item.path],
            user: 'JJ',
            userImage: 'assets/images/profiles/profile_1.jpg',
            duration: item.duration!,
          ),
        );
      }
    });
  }

  void _openReel(ChatMessage tapped) {
    final reels = _messages.where((m) => m.type == ChatType.reel).toList();
    Get.toNamed(
      AppRoutes.reelspost,
      arguments: {
        'posts': [
          for (final m in reels)
            PostItem(
              id: 'chat_reel_${identityHashCode(m)}',
              profileImage: m.userImage,
              userName: m.user,
              location: '',
              timeAgo: 'now',
              postImage: m.images.first,
              likeCount: 0,
              commentCount: 0,
              commentUserName: '',
              commentText: '',
              isReel: true,
            ),
        ],
        'index': reels.indexOf(tapped),
      },
    );
  }

  // One post holding all the photos, so they swipe sideways inside it.
  void _openPhoto(ChatMessage m, [int index = 0]) {
    Get.toNamed(
      AppRoutes.reelspost,
      arguments: {
        'posts': [
          PostItem(
            id: 'chat_photo_${m.images[index]}_${m.images.length}',
            profileImage: 'assets/images/profiles/profile_1.jpg',
            userName: 'JJ',
            location: '',
            timeAgo: m.text,
            postImage: m.images[index],
            images: m.images,
            likeCount: 0,
            commentCount: 0,
            commentUserName: '',
            commentText: '',
          ),
        ],
        'index': 0,
      },
    );
  }

  Widget _buildMessage(ChatMessage m) {
    if (m.type == ChatType.timestamp) {
      return Center(
        child: Text(
          m.text,
          style: const TextStyle(color: AppColors.white, fontSize: 12),
        ),
      );
    }
    final Widget child = switch (m.type) {
      ChatType.text => ChatTextBubble(
        text: m.text,
        isMine: m.isMine,
        quote: m.quote,
      ),
      // Share navigation goes here later.
      ChatType.photo => ChatPhotoMessage(
        image: m.images.first,
        time: m.text,
        onTap: () => _openPhoto(m),
        onShare: () => _share(m),
      ),
      ChatType.photos => ChatMultiPhoto(
        images: m.images,
        onTap: (i) => _openPhoto(m, i),
      ),
      ChatType.reel => ChatVideoMessage(message: m, onTap: () => _openReel(m)),
      ChatType.invite ||
      ChatType.accepted ||
      ChatType.rejected => PulseInvitationCard(
        type: m.type,
        onChoice: _answerInvite,
        reason: m.reason,
      ),
      ChatType.callStarted => VideoCallTile(ended: false, time: m.text),
      ChatType.audioStarted => VideoCallTile(
        ended: false,
        time: m.text,
        isAudio: true,
      ),
      ChatType.audioEnded => VideoCallTile(
        ended: true,
        time: m.text,
        isAudio: true,
      ),
      ChatType.callEnded => VideoCallTile(ended: true, time: m.text),
      ChatType.timestamp => const SizedBox.shrink(),
    };
    final reaction = _reactions[m];
    final bubble = ChatMessageBubble(
      isMine: m.isMine,
      avatar: m.showAvatar ? _avatar : null,
      child: reaction == null ? child : _withReaction(child, reaction),
    );
    // Room under the bubble for the part of the badge that hangs out.
    return reaction == null
        ? bubble
        : Padding(padding: const EdgeInsets.only(bottom: 18), child: bubble);
  }

  // White reaction badge on the bottom right of a bubble.
  Widget _withReaction(Widget child, String reaction) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: 8,
          bottom: -18,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: const [
                BoxShadow(color: AppColors.shadow, blurRadius: 6),
              ],
            ),
            child: Text(reaction, style: const TextStyle(fontSize: 20)),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    // Same width rule as the Message screen.
    final contentWidth = screenWidth >= 600
        ? (screenWidth * 0.4).clamp(480.0, screenWidth)
        : screenWidth;
    final visible = _messages.where((m) {
      if (_accepted == null) return true;
      if (m.type == ChatType.accepted) return _accepted!;
      if (m.type == ChatType.rejected) return !_accepted!;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: contentWidth,
            child: Column(
              children: [
                ChatHeader(
                  name: _name,
                  avatar: _avatar,
                  onCall: _addCall,
                  onPulse: _openPulse,
                ),
                if (_pinned.isNotEmpty) _pinnedBar(_pinned.last),
                Expanded(
                  child: CustomPaint(
                    painter: _GridPainter(),
                    child: Column(
                      children: [
                        Expanded(
                          // reverse: opens at the newest message.
                          child: SingleChildScrollView(
                            reverse: true,
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: 16,
                              children: [
                                for (final message in visible)
                                  KeyedSubtree(
                                    key: message.type == ChatType.timestamp
                                        ? null
                                        : _keys.putIfAbsent(
                                            message,
                                            GlobalKey.new,
                                          ),
                                    child: _messageItem(message),
                                  ),
                              ],
                            ),
                          ),
                        ),
                        if (_replyingTo != null) _replyBar(_replyingTo!),
                        ChatInputBar(onSend: _send, onPhotos: _pickMedia),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Purple background with the faint grid from the design.
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF5452D1),
    );
    final line = Paint()
      ..color = const Color(0x0DFFFFFF)
      ..strokeWidth = 3;
    for (var x = 8.0; x < size.width; x += 142) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
    for (var y = 88.0; y < size.height; y += 142) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(_GridPainter oldDelegate) => false;
}
