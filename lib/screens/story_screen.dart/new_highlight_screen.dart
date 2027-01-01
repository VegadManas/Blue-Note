import 'package:bluenote/models/highlight_store.dart';
import 'package:bluenote/models/profile_content.dart';
import 'package:bluenote/models/sotry_slide.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/story_screen.dart/widgets/story_alert.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Put stories in a new highlight folder or in one you already have.
class NewHighlightScreen extends StatefulWidget {
  const NewHighlightScreen({
    super.key,
    required this.stories,
    required this.current,
  });

  final List<StorySlide> stories;
  final int current; // the story that was on screen

  @override
  State<NewHighlightScreen> createState() => _NewHighlightScreenState();
}

class _NewHighlightScreenState extends State<NewHighlightScreen> {
  final _name = TextEditingController();
  late final Set<int> _selected = {widget.current};
  late int _cover = widget.current;
  ProfileHighlight? _folder; // null means a new folder
  bool _saved = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  String get _coverImage =>
      _folder?.imagePath ?? widget.stories[_cover].imagePath;

  // Tap adds a story and makes it the cover. Tap the cover again to remove it.
  void _toggle(int index) {
    setState(() {
      if (index == _cover && _selected.length > 1) {
        _selected.remove(index);
        _cover = _selected.last;
      } else {
        _selected.add(index);
        _cover = index;
      }
    });
  }

  void _save() {
    FocusScope.of(context).unfocus();
    final stories = [
      for (var i = 0; i < widget.stories.length; i++)
        if (_selected.contains(i)) widget.stories[i],
    ];
    final folder = _folder;

    if (folder == null) {
      final name = _name.text.trim();
      HighlightStore.create(
        name.isEmpty ? 'Highlights' : name,
        _coverImage,
        stories,
      );
    } else {
      HighlightStore.addTo(folder, stories);
    }
    setState(() => _saved = true);
  }

  void _onAlert(bool viewProfile) {
    if (!viewProfile) {
      Navigator.of(context).pop(); // back to the story
      return;
    }
    Get.until((route) => route.isFirst);
    Get.toNamed(AppRoutes.mineprofile);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_saved,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _onAlert(false);
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildPage(),
          if (_saved) ...[
            GestureDetector(
              onTap: () => _onAlert(false),
              child: ColoredBox(color: AppColors.black.withValues(alpha: 0.5)),
            ),
            StoryAlert(
              image: _coverImage,
              title: 'Added to highlights',
              message: 'Highlights stay on your profile until you remove them.',
              actionText: 'View on profile',
              cancelText: 'Done',
              actionColor: AppColors.button,
              onResult: _onAlert,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPage() {
    final outline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: AppColors.border),
    );

    return Scaffold(
      backgroundColor: AppColors.offWhite,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        surfaceTintColor: AppColors.white,
        titleSpacing: 0,
        leading: IconButton(
          onPressed: Get.back,
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
        ),
        title: const Text(
          'New highlight',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
        shape: const Border(bottom: BorderSide(color: AppColors.border)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              onTap: _save,
              child: Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.button, AppColors.accentBlue],
                  ),
                ),
                child: const Icon(
                  Icons.check,
                  size: 20,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 32, 16, 24),
        children: [
          Center(
            child: Container(
              width: 112,
              height: 112,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.chipBorder, width: 2),
              ),
              child: ClipOval(child: AppImage(_coverImage)),
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 29),
            child: TextField(
              controller: _name,
              enabled: _folder == null,
              textAlign: TextAlign.center,
              maxLength: 20,
              decoration: InputDecoration(
                hintText: _folder?.label ?? 'Highlights',
                hintStyle: const TextStyle(color: AppColors.hint),
                counterText: '',
                filled: true,
                fillColor: AppColors.white,
                enabledBorder: outline,
                disabledBorder: outline,
                focusedBorder: outline,
              ),
            ),
          ),
          const SizedBox(height: 24),
          if (_folder == null)
            _buildCard('CHOOSE COVER FROM SELECTED STORIES', [
              for (var i = 0; i < widget.stories.length; i++)
                _buildThumb(
                  widget.stories[i].imagePath,
                  isActive: i == _cover,
                  isAdded: _selected.contains(i),
                  onTap: () => _toggle(i),
                ),
            ]),
          const SizedBox(height: 16),
          ValueListenableBuilder(
            valueListenable: HighlightStore.folders,
            builder: (_, folders, _) => _buildCard('SAVE TO', [
              _buildThumb(
                null,
                label: 'New',
                isActive: _folder == null,
                onTap: () => setState(() => _folder = null),
              ),
              for (final folder in folders)
                _buildThumb(
                  folder.imagePath,
                  label: folder.label,
                  isActive: _folder?.id == folder.id,
                  onTap: () => setState(() => _folder = folder),
                ),
            ]),
          ),
        ],
      ),
    );
  }

  // White card with a title and a sideways list of pictures.
  Widget _buildCard(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: AppColors.muted),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThumb(
    String? image, {
    required bool isActive,
    required VoidCallback onTap,
    bool isAdded = false,
    String? label,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isActive ? AppColors.button : AppColors.border,
                  width: isActive ? 2 : 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: image == null
                    ? const Icon(Icons.add, color: AppColors.black)
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          AppImage(image),
                          if (isAdded)
                            const Align(
                              alignment: Alignment.topRight,
                              child: Icon(
                                Icons.check_circle,
                                size: 18,
                                color: AppColors.button,
                              ),
                            ),
                        ],
                      ),
              ),
            ),
            if (label != null) ...[
              const SizedBox(height: 4),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: AppColors.black),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
