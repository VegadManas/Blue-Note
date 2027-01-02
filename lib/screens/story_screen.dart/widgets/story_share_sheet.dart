/*
 Bottom sheet opened by the Send button of a story.
 Top: search and a list of people / groups (mock data). Tap one to select it,
 then Send. The sheet returns that person to showShareSheet.
 Bottom: Copy link, WhatsApp, Snapchat, Share (phone's share sheet) and SMS.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Who to open a chat with after Send.
typedef ShareRecipient = ({String name, String avatar});

const _background = Color(0xFF201B24);
const _dir = 'assets/images/profiles';
const _icons = 'assets/icons/share_icons';

// TODO: use the real story link later.
const _storyLink = 'https://example.com/story';

// Mock data. Two pictures means a group.
const _people = [
  (name: 'Kenji M.', images: ['$_dir/profile_2.jpg']),
  (name: 'Milo Chen', images: ['$_dir/profile_4.png']),
  (name: 'Sara Kim', images: ['$_dir/profile_3.jpg']),
  (name: 'jiaas peru', images: ['$_dir/defult_profile_1.png']),
  (
    name: 'Weekend Crew',
    images: ['$_dir/profile_3.jpg', '$_dir/profile_2.jpg'],
  ),
  (name: 'Gaurav', images: ['$_dir/profile_1.jpg']),
  (name: 'Gaurav', images: ['$_dir/profile_6.jpg']),
];

class StoryShareSheet extends StatefulWidget {
  const StoryShareSheet({super.key, required this.imagePath});

  // The story picture: an asset path or a URL.
  final String imagePath;

  @override
  State<StoryShareSheet> createState() => _StoryShareSheetState();
}

class _StoryShareSheetState extends State<StoryShareSheet> {
  String _query = '';
  bool _sharing = false;
  ({String name, List<String> images})? _selected;

  // Closes the sheet and hands the selected person back.
  void _send() {
    final person = _selected!;
    Navigator.pop<ShareRecipient>(context, (
      name: person.name,
      avatar: person.images.first, // groups use their first picture
    ));
  }

  // Phone's own share sheet.
  Future<void> _share() async {
    if (_sharing) return; // ignore double taps
    _sharing = true;
    try {
      await SharePlus.instance.share(ShareParams(text: _storyLink));
    } catch (error) {
      debugPrint('Share failed: $error');
    } finally {
      _sharing = false;
    }
  }

  // Opens a link in another app. false means nothing could open it.
  Future<bool> _open(String link) async {
    try {
      return await launchUrl(
        Uri.parse(link),
        mode: LaunchMode.externalApplication,
      );
    } catch (error) {
      debugPrint('Could not open $link: $error');
      return false;
    }
  }

  void _openWhatsApp() {
    _open('https://wa.me/?text=${Uri.encodeComponent(_storyLink)}');
  }

  // Snapchat takes no text this way, so the link is copied for pasting.
  Future<void> _openSnapchat() async {
    await Clipboard.setData(const ClipboardData(text: _storyLink));
    if (!await _open('snapchat://')) {
      await _open('https://www.snapchat.com/');
    }
  }

  void _openSms() {
    _open('sms:?body=${Uri.encodeComponent(_storyLink)}');
  }

  Future<void> _copyLink() async {
    await Clipboard.setData(const ClipboardData(text: _storyLink));
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final people = _people
        .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide(color: AppColors.white.withValues(alpha: 0.2)),
    );

    return Padding(
      // Moves the sheet above the keyboard.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Material(
        color: _background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.65,
            child: Column(
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (v) => setState(() => _query = v),
                          style: const TextStyle(color: AppColors.white),
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: const TextStyle(color: AppColors.hint),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: AppColors.hint,
                            ),
                            isDense: true,
                            enabledBorder: border,
                            focusedBorder: border,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {}, // TODO: create group
                        icon: const Icon(
                          Icons.group_add_outlined,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 3,
                    padding: const EdgeInsets.only(top: 16),
                    childAspectRatio: 1.05,
                    children: [for (final p in people) _person(p)],
                  ),
                ),
                if (_selected != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: GradientPillButton(
                      label: 'Send',
                      height: 44,
                      width: double.infinity,
                      fontSize: 14,
                      onTap: _send,
                    ),
                  ),
                Divider(
                  height: 1,
                  color: AppColors.white.withValues(alpha: 0.15),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _action(
                        const Icon(Icons.link, color: AppColors.white),
                        'Copy link',
                        _copyLink,
                      ),
                      _action(
                        _appIcon('whatsapp.jpg'),
                        'WhatsApp',
                        _openWhatsApp,
                      ),
                      _action(
                        _appIcon('snapchat.png'),
                        'Snapchat',
                        _openSnapchat,
                      ),
                      _action(
                        const Icon(
                          Icons.share_outlined,
                          color: AppColors.white,
                        ),
                        'Share',
                        _share,
                      ),
                      _action(_appIcon('sms.png'), 'SMS', _openSms),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _picture(String image, double size) {
    return ClipOval(
      child: SizedBox.square(dimension: size, child: AppImage(image)),
    );
  }

  // Tap to select, tap again to clear.
  Widget _person(({String name, List<String> images}) person) {
    final images = person.images;
    final selected = _selected == person;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _selected = selected ? null : person),
      child: Column(
        children: [
          SizedBox.square(
            dimension: 64,
            child: Stack(
              children: [
                if (images.length == 1)
                  _picture(images.first, 64)
                else ...[
                  _picture(images[0], 44),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: _picture(images[1], 44),
                  ),
                ],
                if (selected)
                  const Positioned(
                    right: 0,
                    bottom: 0,
                    child: CircleAvatar(
                      radius: 11,
                      backgroundColor: AppColors.button,
                      child: Icon(
                        Icons.check,
                        size: 15,
                        color: AppColors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            person.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: AppColors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Round app logo from the share_icons folder.
  Widget _appIcon(String file) {
    return ClipOval(
      child: Image.asset(
        '$_icons/$file',
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _action(Widget icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          SizedBox.square(
            dimension: 48,
            child: CircleAvatar(
              backgroundColor: AppColors.white.withValues(alpha: 0.1),
              child: icon,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: AppColors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
