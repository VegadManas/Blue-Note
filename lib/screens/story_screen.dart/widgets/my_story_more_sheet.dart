// "More" menu of your own story. Returns the tapped action.
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';

enum MyStoryAction { shareAsPost, save, send, mention, settings, delete }

class MyStoryMoreSheet extends StatelessWidget {
  const MyStoryMoreSheet({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    void pick(MyStoryAction action) => Navigator.pop(context, action);

    return Material(
      color: AppColors.white,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.chipBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ClipOval(
                    child: SizedBox.square(
                      dimension: 40,
                      child: AppImage(image),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your story',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '42 views · 12 likes · 1h ago',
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
              _shareCard(() => pick(MyStoryAction.shareAsPost)),
              const SizedBox(height: 16),
              Row(
                spacing: 8,
                children: [
                  _tile(
                    Icons.file_download_outlined,
                    'Save photo',
                    () => pick(MyStoryAction.save),
                  ),
                  _tile(
                    Icons.near_me_outlined,
                    'Send to...',
                    () => pick(MyStoryAction.send),
                  ),
                  _tile(
                    Icons.alternate_email,
                    'Mention',
                    () => pick(MyStoryAction.mention),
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
                      leading: const Icon(Icons.settings_outlined, size: 20),
                      title: const Text(
                        'Story settings',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      trailing: const Text('Everyone'),
                      onTap: () => pick(MyStoryAction.settings),
                    ),
                    const Divider(height: 1, color: AppColors.chipBorder),
                    ListTile(
                      dense: true,
                      leading: const Icon(
                        Icons.delete_outline,
                        size: 20,
                        color: AppColors.danger,
                      ),
                      title: const Text(
                        'Delete story',
                        style: TextStyle(
                          color: AppColors.danger,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () => pick(MyStoryAction.delete),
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

  Widget _shareCard(VoidCallback onTap) {
    final radius = BorderRadius.circular(16);

    return Material(
      color: Colors.transparent,
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: const LinearGradient(
            colors: [AppColors.button, AppColors.link],
          ),
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: const ListTile(
            leading: Icon(Icons.add_photo_alternate_outlined),
            iconColor: AppColors.white,
            textColor: AppColors.white,
            title: Text(
              'Share as BlueNote',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              'Turn this story into a permanent post',
              style: TextStyle(fontSize: 12),
            ),
            trailing: Icon(Icons.arrow_forward),
          ),
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String label, VoidCallback onTap) {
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
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Icon(icon, size: 22),
                const SizedBox(height: 10),
                Text(label, style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
