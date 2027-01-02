/*
 The Posts / Collects / Draft tab bar. The selected tab has a gradient label and
 a matching gradient line under it. The parent keeps the selected tab and gets
 onSelected.
 ProfileTab is the list of tabs, add a value there to add a tab.
 labels (optional) replaces the three tab names, in order. Another user's
 profile passes ['Posts', 'Videos', 'Reposts'] and treats the tabs by position.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

enum ProfileTab { posts, collects, draft }

class ProfileTabs extends StatelessWidget {
  const ProfileTabs({
    super.key,
    required this.selected,
    required this.onSelected,
    this.labels,
  });

  final ProfileTab selected;
  final ValueChanged<ProfileTab> onSelected;
  final List<String>? labels;

  // Shared by the selected label and its underline.
  static const _selectedGradient = LinearGradient(
    colors: [AppColors.primary, AppColors.primary2],
  );

  String _label(ProfileTab tab) {
    final custom = labels;
    if (custom != null && tab.index < custom.length) return custom[tab.index];

    switch (tab) {
      case ProfileTab.posts:
        return 'Posts';
      case ProfileTab.collects:
        return 'Collects';
      case ProfileTab.draft:
        return 'Draft';
    }
  }

  Widget _buildLabel(ProfileTab tab) {
    final isSelected = tab == selected;
    final text = Text(
      _label(tab),
      style: TextStyle(
        // White lets the gradient show in its true colours.
        color: isSelected ? AppColors.white : AppColors.black,
        fontSize: 17,
        fontWeight: FontWeight.w500,
      ),
    );

    if (!isSelected) return text;

    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => _selectedGradient.createShader(bounds),
      child: text,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Text here follows the phone setting, up to 1.3x.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Builder(builder: _buildTabs),
    );
  }

  Widget _buildTabs(BuildContext context) {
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
                      _buildLabel(tab),
                      const SizedBox(height: 8),
                      Container(
                        width: 80,
                        height: 3,
                        decoration: BoxDecoration(
                          gradient: tab == selected ? _selectedGradient : null,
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
