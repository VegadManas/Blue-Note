import 'package:bluenote/models/current_user.dart';
import 'package:bluenote/models/highlight_store.dart';
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/sotry_slide.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/home_screen.dart';
import 'package:bluenote/screens/story_screen.dart/new_highlight_screen.dart';
import 'package:bluenote/screens/story_screen.dart/story_insights_screen.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/my_story_more_sheet.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/my_story_view.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/other_story_more_sheet.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/other_story_view.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/story_alert.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/story_more_sheet.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/avatar_stack.dart';
import 'package:bluenote/widgets/floating_hearts.dart';
import 'package:bluenote/widgets/heart_animation.dart';
import 'package:bluenote/widgets/share_sheet.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gal/gal.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/*
 Story viewer and Story Insights in one screen, like Instagram.
 Tap "insights" (or swipe up on the story): the panel rises from the bottom
 and the stories shrink into small cards above it. Swipe the cards to change
 story. Drag the panel down, tap X or press back to return to the full story.
 Works in portrait, landscape and on wide screens.
*/
// Mock data. Add or remove items: the progress bars follow the list.
const _mockSlides = [
  StorySlide(
    imagePath: 'assets/images/posts/post_1.jpg',
    date: '25 November 2026',
    stickerImage: 'assets/images/posts/post_10.jpg',
  ),
  StorySlide(
    imagePath: 'assets/images/posts/post_4.jpg',
    date: '25 November 2026',
  ),
  StorySlide(
    imagePath: 'assets/images/posts/post_7.jpg',
    date: '26 November 2026',
    stickerImage: 'assets/images/posts/post_12.jpg',
  ),
];

// Open your own story with:
// Get.toNamed(AppRoutes.story, arguments: myStoryArgument);
const myStoryArgument = 'myStory';

// Your own story. Add more items to get more progress bars.
const _mySlides = [
  StorySlide(imagePath: 'assets/images/posts/post_1.jpg', date: '1h'),
  StorySlide(imagePath: 'assets/images/posts/post_2.jpg', date: '1h'),
  StorySlide(imagePath: 'assets/images/posts/post_4.jpg', date: '1h'),
  StorySlide(imagePath: 'assets/images/posts/post_7.jpg', date: '1h'),
];

const _defaultTitle = 'Highlights';
const _storyDuration = Duration(seconds: 5);

// true plays the floating hearts on the Activity button, false stops them.
const _showHeartBubbles = true;

// Mock viewers shown as small pictures on the Activity button.
const _mockViewers = [
  'assets/images/profiles/profile_1.jpg',
  'assets/images/profiles/profile_2.jpg',
  'assets/images/profiles/profile_3.jpg',
];

class StoryScreen extends StatefulWidget {
  final StoryType type;

  const StoryScreen({super.key, this.type = StoryType.highlight});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: _storyDuration,
  );
  final _messageFocus = FocusNode();
  int _index = 0;

  // Moves the insights panel. Its size also drives the small story cards.
  final _sheet = DraggableScrollableController();
  bool _insightsOpen = false;

  // The pop-up on screen. null means no pop-up.
  StoryAlert? _alert;

  // The story tapped on the home screen. null when opened another way.
  StoryItem? _item = Get.arguments is StoryItem
      ? Get.arguments as StoryItem
      : null;

  // The three views: your story, someone else's story, or a highlight.
  late bool _isMine =
      _item?.status == StoryStatus.add || Get.arguments == myStoryArgument;
  late bool _isOther = _item != null && !_isMine;

  late List<StorySlide> _slides = _createSlides();

  // Used by the other person's view.
  final _message = TextEditingController();
  final _liked = <int>{};
  bool _muted = false;
  bool _inChat = false;

  // Big heart shown on Like / Unlike. 0 means no heart on screen. Every tap
  // gives a new number, which starts the animation again.
  int _heartBurst = 0;
  bool _heartRemoving = false;

  // True while the phone keyboard is on screen.
  bool _keyboardOpen = false;

  List<StorySlide> _createSlides() {
    final item = _item;

    // A highlight opened from the profile shows its own stories.
    final highlight = _highlight;
    if (highlight != null) {
      return List.of(HighlightStore.storiesOf(highlight));
    }

    if (item == null) {
      return List.of(_isMine ? _mySlides : _mockSlides);
    }

    // Use all story images, including the first image.
    return [
      for (final path in item.allImages)
        StorySlide(imagePath: path, date: '2h'),
    ];
  }

  // The tapped highlight, sent from the profile screen.
  final ProfileHighlight? _highlight = Get.arguments is ProfileHighlight
      ? Get.arguments as ProfileHighlight
      : null;

  @override
  void initState() {
    super.initState();
    _progress.addStatusListener((status) {
      if (status == AnimationStatus.completed) _next();
    });
    // Pause the story while the user is typing.
    _messageFocus.addListener(() {
      if (_messageFocus.hasFocus) {
        _progress.stop();
      } else {
        _resume();
      }
    });
    _sheet.addListener(_onSheetMoved);
    _progress.forward();
  }

  // Runs when the keyboard opens or closes. It is read here, above the
  // Scaffold, because inside the Scaffold body the keyboard height is 0.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final open = MediaQuery.viewInsetsOf(context).bottom > 0;
    // Keyboard closed with the back button: leave the message box too,
    // so the story plays again.
    if (_keyboardOpen && !open && _isOther) _messageFocus.unfocus();
    _keyboardOpen = open;
  }

  @override
  void dispose() {
    _progress.dispose();
    _messageFocus.dispose();
    _message.dispose();
    _sheet.dispose();
    super.dispose();
  }

  void _show(int index) {
    setState(() {
      _index = index;
      _heartBurst = 0; // the heart belongs to the old story
    });
    _progress.forward(from: 0);
  }

  void _next() {
    if (_index < _slides.length - 1) {
      _show(_index + 1);
    } else if (!_openStory(1)) {
      _show(0); // highlights and your own story replay themselves
    }
  }

  void _previous() {
    if (_index > 0) {
      _show(_index - 1);
    } else if (!_openStory(-1)) {
      _show(0);
    }
  }

  bool _openStory(int step) {
    final item = _item;
    if (item == null) return false;
    // Your own story is not part of the order of other people's stories.
    final others = mockStories
        .where((story) => story.status != StoryStatus.add)
        .toList();
    final current = others.indexOf(item);
    if (current < 0) return false;

    _messageFocus.unfocus();
    _message.clear();
    _item = others[(current + step) % others.length];
    _slides = _createSlides();
    _muted = false;
    _show(0); // rebuilds and restarts the timer
    return true;
  }

  // Plays the story only when nothing is covering it.
  void _resume() {
    if (_alert == null && !_insightsOpen && !_inChat) _progress.forward();
  }

  // Pauses the story while the panel is up, and plays it again when closed.
  void _onSheetMoved() {
    if (!_sheet.isAttached) return;
    final open = _sheet.size > 0.001;
    if (open == _insightsOpen) return;
    setState(() => _insightsOpen = open);
    open ? _progress.stop() : _resume();
  }

  void _openInsights() {
    if (!_sheet.isAttached) return;
    _progress.stop();
    setState(() => _insightsOpen = true);
    _messageFocus.unfocus();
    _animateSheet(StoryInsightsScreen.openSize);
  }

  void _closeInsights() => _animateSheet(0);

  void _animateSheet(double size) {
    _sheet.animateTo(
      size,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
    );
  }

  // Picks a story from the small cards. It stays paused.
  void _selectSlide(int index) {
    setState(() => _index = index.clamp(0, _slides.length - 1));
    _progress.reset();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // The phone's back button closes the pop-up or the panel first.
      canPop: _alert == null && !_insightsOpen,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_alert != null) {
          _closeAlert();
        } else {
          _closeInsights();
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.storyBar,
        body: Stack(
          fit: StackFit.expand,
          children: [
            SafeArea(
              child: _isMine
                  ? _buildMyStory()
                  : _isOther
                  ? _buildOtherStory()
                  : _buildViewer(),
            ),
            SafeArea(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (_insightsOpen) _buildSmallStories(),
                  StoryInsightsScreen(
                    controller: _sheet,
                    onSendTap: (_) => _showShareSheet(),
                    onDeleteTap: _isMine ? _confirmDelete : _confirmRemove,
                  ),
                ],
              ),
            ),
            if (_alert != null) ...[
              // Dark layer behind the pop-up. Tap it to close.
              GestureDetector(
                onTap: _closeAlert,
                child: ColoredBox(
                  color: AppColors.black.withValues(alpha: 0.5),
                ),
              ),
              _alert!,
            ],
          ],
        ),
      ),
    );
  }

  // Centred on wide screens, and still fits when the height is small.
  Widget _buildViewer() {
    // Screen size doesn't change with the keyboard, so typing keeps focus.
    final landscape = MediaQuery.sizeOf(context).height < 500;

    return LayoutBuilder(
      builder: (_, constraints) => Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: landscape ? 700 : 500),
          child: Column(
            children: [
              // Hidden when the keyboard leaves very little room.
              if (constraints.maxHeight > 220) ...[
                _buildProgressBars(),
                _buildHeader(),
              ],
              Expanded(child: _buildStory()),
              _buildBottom(landscape),
            ],
          ),
        ),
      ),
    );
  }

  // Your story: same progress bars, gestures and insights panel.
  Widget _buildMyStory() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        // Only the small avatar changes. The story photos stay the same.
        child: ValueListenableBuilder(
          valueListenable: CurrentUser.avatar,
          builder: (_, avatar, _) => MyStoryView(
            progressBars: _buildProgressBars(),
            story: _buildStory(),
            avatar: avatar,
            viewers: _mockViewers,
            onNameTap: _openMyProfile,
            onClose: Get.back,
            onSeenByTap: _openInsights,
            onHighlight: _addToHighlight,
            onShare: _showShareSheet,
            onMore: _showMyStoryOptions,
          ),
        ),
      ),
    );
  }

  void _openMyProfile() {
    // TODO: add your profile route here.
  }

  // Opens New highlight. The story waits until it is closed.
  Future<void> _addToHighlight() async {
    _progress.stop();
    await Get.to(
      () => NewHighlightScreen(stories: List.of(_slides), current: _index),
    );
    if (mounted) _resume();
  }

  // The "More" menu of your story.
  Future<void> _showMyStoryOptions() async {
    _progress.stop();
    final action = await showModalBottomSheet<MyStoryAction>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 500),
      builder: (_) => MyStoryMoreSheet(image: _slides[_index].imagePath),
    );
    if (!mounted) return;

    switch (action) {
      case MyStoryAction.delete:
        _confirmDelete(); // stays paused until answered
        return;
      case MyStoryAction.send:
        await _showShareSheet();
        return;
      case MyStoryAction.settings:
        await Get.toNamed(AppRoutes.storysetting);
      case MyStoryAction.save:
        await _savePhoto();
      case MyStoryAction.shareAsPost:
        break; // TODO: add the create post route.
      case MyStoryAction.mention:
        break; // TODO: add the mention screen.
      case null:
        break;
    }
    if (mounted) _resume();
  }

  // Saves the story picture to the phone's gallery.
  Future<void> _savePhoto() async {
    var message = 'Photo saved';
    try {
      final data = await rootBundle.load(_slides[_index].imagePath);
      await Gal.putImageBytes(
        data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      );
    } catch (error) {
      debugPrint('Save failed: $error');
      message = "Couldn't save the photo";
    }
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  void _confirmDelete() {
    _openAlert(
      StoryAlert(
        title: 'Delete story?',
        message: 'This story will be removed and no one can see it.',
        actionText: 'Delete',
        cancelText: 'Cancel',
        actionColor: AppColors.danger,
        onResult: (delete) {
          if (delete) {
            // No story left: close the screen.
            if (_slides.length == 1) {
              Navigator.of(context).pop();
              return;
            }
            setState(() {
              _slides.removeAt(_index);
              if (_index >= _slides.length) _index = _slides.length - 1;
            });
            _progress.reset();
            if (_insightsOpen) _closeInsights();
          }
          _closeAlert();
        },
      ),
    );
  }

  // Someone else's story.
  Widget _buildOtherStory() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: OtherStoryView(
          progressBars: _buildProgressBars(),
          story: _buildStoryWithHeart(),
          name: _item!.label,
          avatar: _item!.imagePath,
          liked: _liked.contains(_index),
          messageFocus: _messageFocus,
          messageController: _message,
          typing: _keyboardOpen && _messageFocus.hasFocus,
          onProfileTap: _openOtherProfile,
          onClose: Get.back,
          onSend: _sendMessage,
          onLike: _toggleLike,
          onShare: _showShareSheet,
          onMore: _showOtherStoryOptions,
        ),
      ),
    );
  }

  Future<void> _openOtherProfile() async {
    _messageFocus.unfocus();
    _progress.stop();
    // Came from that profile: go back instead of opening it twice.
    if (Get.previousRoute == AppRoutes.otherProfileScreen) {
      Get.back();
      return;
    }
    await Get.toNamed(AppRoutes.otherProfileScreen, arguments: _item);
    if (mounted) _resume();
  }

  void _toggleLike() {
    setState(() {
      if (!_liked.remove(_index)) _liked.add(_index);
      _heartRemoving = !_liked.contains(_index);
      _heartBurst++;
    });
  }

  // The story with the heart on top. Like: it moves up into the middle.
  // Unlike: it moves down and fades away.
  Widget _buildStoryWithHeart() {
    return Stack(
      fit: StackFit.expand,
      children: [
        _buildStory(),
        if (_heartBurst > 0)
          // Taps and swipes still reach the story.
          IgnorePointer(
            child: HeartAnimation(
              key: ValueKey(_heartBurst),
              isRemoving: _heartRemoving,
              // 180 below the middle: where Like starts and Unlike ends.
              startOffset: const Offset(0, 180),
              tilt: 0, // straight up and down
              removalCurve: Curves.easeInCubic,
              onComplete: () {
                if (mounted) setState(() => _heartBurst = 0);
              },
            ),
          ),
      ],
    );
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty || _inChat) return;
    _inChat = true;
    _progress.stop();
    _message.clear();
    _messageFocus.unfocus();
    await Get.toNamed(
      AppRoutes.chatscreen,
      arguments: {'name': _item!.label, 'avatar': _item!.imagePath},
    );
    _inChat = false;
    if (mounted) _resume();
  }

  Future<void> _showOtherStoryOptions() async {
    _messageFocus.unfocus();
    _progress.stop();
    final result = await showModalBottomSheet<(OtherStoryAction, String?)>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 500),
      builder: (_) => OtherStoryMoreSheet(
        name: _item!.label,
        avatar: _item!.imagePath,
        muted: _muted,
      ),
    );
    if (!mounted) return;

    switch (result?.$1) {
      case OtherStoryAction.copyLink:
        // TODO: use the real story link.
        await Clipboard.setData(
          const ClipboardData(text: 'https://example.com/story'),
        );
        if (mounted) _showMessage('Link copied');
      case OtherStoryAction.share:
        await _showShareSheet();
        return;
      case OtherStoryAction.mute:
        setState(() => _muted = !_muted);
        // TODO: set the song player's volume here.
        _showMessage(_muted ? 'Story sound muted' : 'Story sound on');
      case OtherStoryAction.sendTo:
        _showMessage('Sent to ${result?.$2}');
      case OtherStoryAction.about:
        await _openOtherProfile();
        return;
      case OtherStoryAction.report:
        _showMessage('Story reported'); // TODO: add the report screen.
      case null:
        break;
    }
    if (mounted) _resume();
  }

  void _openAlert(StoryAlert alert) {
    _messageFocus.unfocus();
    _progress.stop();
    setState(() => _alert = alert);
  }

  void _closeAlert() {
    setState(() => _alert = null);
    _resume();
  }

  // Slides up from the bottom. The story waits until it is closed.
  Future<void> _showMoreOptions() async {
    _messageFocus.unfocus();
    _progress.stop();

    final remove = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white.withValues(alpha: 0),
      builder: (_) => const StoryMoreSheet(),
    );

    if (!mounted) return;
    if (remove == true) {
      _confirmRemove();
    } else {
      _resume();
    }
  }

  // Asks before removing the story on screen.
  void _confirmRemove() {
    _openAlert(
      StoryAlert(
        title: 'Remove video\nfrom highlight?',
        message:
            "You'll still be able to see this video in your archive. "
            'You can delete it permanently from archive.',
        actionText: 'Remove video',
        cancelText: 'Cancel',
        actionColor: AppColors.danger,
        onResult: (remove) {
          if (remove) {
            final highlight = _highlight;
            if (highlight != null) {
              HighlightStore.removeAt(highlight, _index);
            }
            // No story left: close the screen.
            if (_slides.length == 1) {
              Navigator.of(context).pop();
              return;
            }
            setState(() {
              _slides.removeAt(_index);
              if (_index >= _slides.length) _index = _slides.length - 1;
            });
            _progress.reset();
            if (_insightsOpen) _closeInsights();
          }
          _closeAlert();
        },
      ),
    );
  }

  // Opened by the Create button.
  void _showVideoAlert() {
    _openAlert(
      StoryAlert(
        image: CurrentUser.avatar.value,
        title: 'Turn your highlight\ninto a video',
        message:
            'Story highlights like yours make great videos. Automatically '
            'sync to songs, add stickers and effects, and more, in just a '
            'few taps.',
        actionText: 'Try it',
        cancelText: 'Not now',
        actionColor: AppColors.button,
        onResult: (tryIt) {
          if (tryIt) {
            // TODO: open the video editor
          }
          _closeAlert();
        },
      ),
    );
  }

  Widget _buildProgressBars() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Row(
        spacing: 4,
        children: [
          for (var i = 0; i < _slides.length; i++)
            Expanded(
              child: AnimatedBuilder(
                animation: _progress,
                builder: (_, _) => LinearProgressIndicator(
                  // Past bars are full, next bars are empty.
                  value: i < _index ? 1 : (i == _index ? _progress.value : 0),
                  minHeight: 2,
                  color: AppColors.white,
                  backgroundColor: AppColors.white.withValues(alpha: 0.3),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    final isLive = widget.type == StoryType.live;
    final title = isLive ? 'Live' : _highlight?.label ?? _defaultTitle;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 6),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: 36,
              child: AppImage(
                _item?.imagePath ??
                    _highlight?.imagePath ??
                    CurrentUser.avatar.value,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: '$title  ',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                    children: [
                      TextSpan(
                        text: _slides[_index].date,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const Row(
                  children: [
                    Icon(Icons.translate, size: 14, color: AppColors.white),
                    SizedBox(width: 4),
                    Text(
                      'See translation',
                      style: TextStyle(color: AppColors.white, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: Get.back,
            icon: const Icon(Icons.close, color: AppColors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildStory() {
    return LayoutBuilder(
      builder: (_, constraints) => GestureDetector(
        // Tap left side: previous. Tap elsewhere: next. Hold: pause.
        onTapUp: (details) {
          details.localPosition.dx < constraints.maxWidth / 3
              ? _previous()
              : _next();
        },
        onLongPressStart: (_) => _progress.stop(),
        onLongPressEnd: (_) => _resume(),
        // Swipe up: open insights.
        onVerticalDragEnd: (details) {
          // Insights are private, so not on other people's stories.
          if (!_isOther && (details.primaryVelocity ?? 0) < -300) {
            _openInsights();
          }
        },
        child: _buildSlide(_slides[_index]),
      ),
    );
  }

  // One story picture with its sticker, chip and caption.
  // Used by the full screen story and by the small cards.
  Widget _buildSlide(StorySlide slide) {
    if (_isMine || _isOther) {
      return SizedBox.expand(
        child: Image.asset(slide.imagePath, fit: BoxFit.cover),
      );
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        AppImage(slide.imagePath),
        // A 390 x 690 design area, scaled to fit any phone.
        // Delete or add a Positioned block to change what is shown.
        FittedBox(
          child: SizedBox(
            width: 390,
            height: 690,
            child: Stack(
              children: [
                // Sticker: only when this story has an image for it
                if (slide.stickerImage != null)
                  Positioned(
                    left: 45,
                    top: 100,
                    child: _buildSticker(slide.stickerImage!),
                  ),
                // Golden Hour chip
                Positioned(right: 28, top: 446, child: _buildChip()),
                // Caption text
                const Positioned(
                  left: 28,
                  right: 90,
                  top: 502,
                  child: Text(
                    'Your caption goes here.\nAdd a second line,\n'
                    'or remove this block.',
                    style: TextStyle(
                      color: AppColors.white,
                      fontFamily: 'monospace',
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // The space above the insights panel: story cards, settings and close.
  Widget _buildSmallStories() {
    return LayoutBuilder(
      builder: (_, constraints) => AnimatedBuilder(
        animation: _sheet,
        builder: (_, _) {
          final size = _sheet.isAttached ? _sheet.size : 0.0;
          // 0 = panel closed, 1 = panel at its normal open height.
          final t = (size / StoryInsightsScreen.openSize).clamp(0.0, 1.0);
          final height = constraints.maxHeight * (1 - size);
          final short = constraints.maxHeight < 500; // landscape

          return Opacity(
            // Fades in quickly, so the change from full screen is soft.
            opacity: (size / 0.1).clamp(0.0, 1.0),
            child: ColoredBox(
              color: AppColors.storyBar,
              child: Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  height: height,
                  width: constraints.maxWidth,
                  child: Stack(
                    children: [
                      // Padding (not top/bottom) stays safe at tiny heights.
                      Positioned.fill(
                        child: Padding(
                          padding: short
                              ? EdgeInsets.symmetric(vertical: 4 * t)
                              : EdgeInsets.only(top: 44 * t, bottom: 12 * t),
                          child: _buildCards(),
                        ),
                      ),
                      if (height > 48) ...[
                        Positioned(
                          left: 4,
                          top: 0,
                          child: IconButton(
                            onPressed: () =>
                                Get.toNamed(AppRoutes.storysetting),
                            icon: const Icon(
                              Icons.settings_outlined,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 4,
                          top: 0,
                          child: IconButton(
                            onPressed: _closeInsights,
                            icon: const Icon(
                              Icons.close,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // The chosen story in the middle, its neighbours on the sides.
  Widget _buildCards() {
    return LayoutBuilder(
      builder: (_, area) {
        var height = area.maxHeight;
        var width = height * 390 / 690;
        if (width > area.maxWidth) {
          width = area.maxWidth;
          height = width * 690 / 390;
        }

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          // Swipe left: next story. Swipe right: previous story.
          onHorizontalDragEnd: (details) {
            final speed = details.primaryVelocity ?? 0;
            if (speed < -100) _selectSlide(_index + 1);
            if (speed > 100) _selectSlide(_index - 1);
          },
          // Slides the cards smoothly when the chosen story changes.
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: _index.toDouble()),
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            builder: (_, page, _) => Stack(
              children: [
                for (var i = 0; i < _slides.length; i++)
                  Positioned(
                    left:
                        (area.maxWidth - width) / 2 + (i - page) * (width + 12),
                    top: (area.maxHeight - height) / 2,
                    width: width,
                    height: height,
                    child: GestureDetector(
                      onTap: () => _selectSlide(i),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: _buildSlide(_slides[i]),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSticker(String image) {
    return Transform.rotate(
      angle: -0.05,
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(width: 276, height: 276, child: AppImage(image)),
            ),
            const SizedBox(height: 8),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'BlueNote / Analog',
                  style: TextStyle(
                    color: AppColors.white,
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
                Icon(Icons.bar_chart, size: 18, color: AppColors.white),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.black,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.favorite, size: 16, color: AppColors.primary2),
          SizedBox(width: 8),
          Text(
            'Golden Hour',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.favorite, size: 16, color: AppColors.primary2),
        ],
      ),
    );
  }

  Widget _buildBottom(bool landscape) {
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.2)),
    );

    final field = TextField(
      focusNode: _messageFocus,
      onTapOutside: (_) => _messageFocus.unfocus(),
      style: const TextStyle(color: AppColors.white, fontSize: 14),
      decoration: InputDecoration(
        hintText: 'Say something...',
        hintStyle: const TextStyle(color: AppColors.hint, fontSize: 14),
        isDense: true,
        enabledBorder: outline,
        focusedBorder: outline,
      ),
    );

    final actions = [
      _buildAction(
        'assets/icons/story_create_icon.svg',
        'Create',
        onTap: _showVideoAlert,
      ),
      _buildAction('assets/icons/story_boost_icon.svg', 'Boost'),
      _buildAction('assets/icons/share.svg', 'Send', onTap: _showShareSheet),
      _buildAction(
        'assets/icons/story_more_icon.svg',
        'More',
        onTap: _showMoreOptions,
      ),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(16, landscape ? 6 : 12, 16, 8),
      // Landscape uses one row to save height.
      child: landscape
          ? Row(
              children: [
                Expanded(child: field),
                const SizedBox(width: 8),
                _buildActivityButton(),
                ...actions,
              ],
            )
          : Column(
              children: [
                field,
                const SizedBox(height: 10),
                Row(
                  children: [
                    _buildActivityButton(),
                    const Spacer(),
                    ...actions,
                  ],
                ),
              ],
            ),
    );
  }

  // People list and Share. The story waits until it is closed.
  Future<void> _showShareSheet() async {
    _messageFocus.unfocus();
    _progress.stop();
    await showShareSheet(context, _slides[_index].imagePath);
    if (mounted) _resume();
  }

  // Viewer pictures with floating hearts above them, then the label.
  Widget _buildActivityButton() {
    return InkWell(
      onTap: _openInsights,
      child: SizedBox(
        width: 54,
        child: Column(
          children: [
            SizedBox(
              height: 22,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: const [
                  AvatarStack(avatars: _mockViewers, size: 22, overlap: 14),
                  Positioned(
                    bottom: 18,
                    child: FloatingHearts(
                      enabled: _showHeartBubbles,
                      width: 36,
                      height: 44,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'insights',
              style: TextStyle(color: AppColors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAction(String iconPath, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {}, // TODO: connect later
      child: SizedBox(
        width: 54,
        child: Column(
          children: [
            SvgPicture.asset(
              iconPath,
              width: 22,
              height: 22,
              colorFilter: const ColorFilter.mode(
                AppColors.white,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: AppColors.white, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}
