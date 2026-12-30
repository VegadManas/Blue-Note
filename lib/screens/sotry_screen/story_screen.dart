import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/sotry_slide.dart';
import 'package:bluenote/screens/sotry_screen/widgets/story_alert.dart';
import 'package:bluenote/screens/sotry_screen/widgets/story_more_sheet.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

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

const _defaultTitle = 'Highlights';
const _defaultAvatar = 'assets/images/profiles/profile_1.jpg';
const _storyDuration = Duration(seconds: 5);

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

  // The pop-up on screen. null means no pop-up.
  StoryAlert? _alert;

  // A copy of the mock list, so a story can be removed.
  final _slides = List.of(_mockSlides);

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
      } else if (_alert == null) {
        _progress.forward();
      }
    });
    _progress.forward();
  }

  @override
  void dispose() {
    _progress.dispose();
    _messageFocus.dispose();
    super.dispose();
  }

  void _show(int index) {
    setState(() => _index = index);
    _progress.forward(from: 0);
  }

  void _next() {
    if (_index < _slides.length - 1) {
      _show(_index + 1);
    } else {
      Get.back();
    }
  }

  void _previous() => _show(_index > 0 ? _index - 1 : 0);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // The phone's back button closes the pop-up first.
      canPop: _alert == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _closeAlert();
      },
      child: Scaffold(
        backgroundColor: AppColors.storyBar,
        body: Stack(
          fit: StackFit.expand,
          children: [
            SafeArea(
              child: Column(
                children: [
                  _buildProgressBars(),
                  _buildHeader(),
                  Expanded(child: _buildStory()),
                  _buildBottom(),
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

  void _openAlert(StoryAlert alert) {
    _messageFocus.unfocus();
    _progress.stop();
    setState(() => _alert = alert);
  }

  void _closeAlert() {
    setState(() => _alert = null);
    _progress.forward();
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
      _progress.forward();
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
        image: _defaultAvatar,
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
              child: AppImage(_highlight?.imagePath ?? _defaultAvatar),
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
        onLongPressEnd: (_) => _progress.forward(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(_slides[_index].imagePath),
            // A 390 x 690 design area, scaled to fit any phone.
            // Delete or add a Positioned block to change what is shown.
            FittedBox(
              child: SizedBox(
                width: 390,
                height: 690,
                child: Stack(
                  children: [
                    // Sticker: only when this story has an image for it
                    if (_slides[_index].stickerImage != null)
                      Positioned(
                        left: 45,
                        top: 100,
                        child: _buildSticker(_slides[_index].stickerImage!),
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
        ),
      ),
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

  Widget _buildBottom() {
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.2)),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Column(
        children: [
          TextField(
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
          ),
          const SizedBox(height: 10),
          // The empty Expanded is the space after Activity.
          Row(
            children: [
              _buildAction('assets/icons/story_activity_icon.svg', 'Activity'),
              const Expanded(child: SizedBox()),
              _buildAction(
                'assets/icons/story_create_icon.svg',
                'Create',
                onTap: _showVideoAlert,
              ),
              _buildAction('assets/icons/story_boost_icon.svg', 'Boost'),
              _buildAction('assets/icons/share.svg', 'Send'),
              _buildAction(
                'assets/icons/story_more_icon.svg',
                'More',
                onTap: _showMoreOptions,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAction(String iconPath, String label, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {}, // TODO: connect later
      child: SizedBox(
        width: 60,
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
