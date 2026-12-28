/*
 The Posts / Collects / Draft tab bar. The selected tab has a purple to blue
 line under it. The parent keeps the selected tab and gets onSelected.
 ProfileTab is the list of tabs, add a value there to add a tab.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum ProfileTab { posts, collects, draft }

class ProfileTabs extends StatelessWidget {
  const ProfileTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final ProfileTab selected;
  final ValueChanged<ProfileTab> onSelected;

  String _label(ProfileTab tab) {
    switch (tab) {
      case ProfileTab.posts:
        return 'Posts';
      case ProfileTab.collects:
        return 'Collects';
      case ProfileTab.draft:
        return 'Draft';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.symmetric(
          horizontal: BorderSide(
            color: AppColors.chipBorder.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: Row(
        children: [
          for (final tab in ProfileTab.values)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onSelected(tab),
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _label(tab),
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 80,
                        height: 3,
                        decoration: BoxDecoration(
                          gradient: tab == selected
                              ? const LinearGradient(
                                  colors: [
                                    AppColors.button,
                                    AppColors.accentBlue,
                                  ],
                                )
                              : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
