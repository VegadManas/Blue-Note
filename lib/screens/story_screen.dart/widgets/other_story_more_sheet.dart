// "More" menu of someone else's story. Returns what was tapped.
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

enum OtherStoryAction { copyLink, share, mute, sendTo, about, report }

// Mock friends for "Send story to".
const _friends = [
  (name: 'kenji', image: 'assets/images/profiles/profile_2.jpg'),
  (name: 'milo', image: 'assets/images/profiles/profile_4.png'),
  (name: 'linnea', image: 'assets/images/profiles/profile_3.jpg'),
];

class OtherStoryMoreSheet extends StatelessWidget {
  const OtherStoryMoreSheet({
    super.key,
    required this.name,
    required this.avatar,
    required this.muted,
  });

  final String name;
  final String avatar;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    // The second value is the friend's name, used only by sendTo.
    void pick(OtherStoryAction action, [String? friend]) =>
        Navigator.pop(context, (action, friend));

    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.chipBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _avatar(avatar, 40),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$name's story",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const Text(
                          'Aoyama Roastery · 2h ago',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.chipBackground,
                    ),
                    icon: const Icon(Icons.close, size: 20),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                spacing: 8,
                children: [
                  _tile(
                    Icons.link,
                    'Copy link',
                    () => pick(OtherStoryAction.copyLink),
                    highlight: true,
                  ),
                  _tile(
                    Icons.near_me_outlined,
                    'Share to...',
                    () => pick(OtherStoryAction.share),
                  ),
                  _tile(
                    muted
                        ? Icons.notifications_off
                        : Icons.notifications_off_outlined,
                    muted ? 'Unmute' : 'Mute',
                    () => pick(OtherStoryAction.mute),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Send story to',
                style: TextStyle(fontSize: 12, color: AppColors.muted),
              ),
              const SizedBox(height: 10),
              Row(
                spacing: 8,
                children: [
                  for (final f in _friends)
                    _person(
                      _avatar(f.image, 50),
                      f.name,
                      () => pick(OtherStoryAction.sendTo, f.name),
                    ),
                  _person(
                    const CircleAvatar(
                      radius: 25,
                      backgroundColor: AppColors.chipBackground,
                      child: Icon(Icons.search, color: AppColors.button),
                    ),
                    'More',
                    () => pick(OtherStoryAction.share),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Material(
                color: AppColors.chipBackground,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(16),
                child: Column(
                  children: [
                    ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.account_circle_outlined,
                        size: 20,
                      ),
                      title: const Text(
                        'About this account',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () => pick(OtherStoryAction.about),
                    ),
                    const Divider(height: 1, color: AppColors.chipBorder),
                    ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.report_outlined,
                        size: 20,
                        color: AppColors.danger,
                      ),
                      title: const Text(
                        'Report story...',
                        style: TextStyle(
                          color: AppColors.danger,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () => pick(OtherStoryAction.report),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatar(String image, double size) => ClipOval(
    child: SizedBox.square(dimension: size, child: AppImage(image)),
  );

  Widget _person(Widget picture, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          picture,
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _tile(
    IconData icon,
    String label,
    VoidCallback onTap, {
    bool highlight = false,
  }) {
    final radius = BorderRadius.circular(16);

    return Expanded(
      child: Material(
        color: AppColors.chipBackground,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: const BorderSide(color: AppColors.chipBorder),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: highlight
                        ? const LinearGradient(
                            colors: [AppColors.button, AppColors.link],
                          )
                        : null,
                  ),
                  child: Icon(
                    icon,
                    size: 22,
                    color: highlight ? AppColors.white : AppColors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(label, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
