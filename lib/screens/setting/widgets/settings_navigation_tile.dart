import 'package:bluenote/screens/setting/widgets/settings_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// A row that opens something: text on the left, optional value and arrow.
class SettingsNavigationTile extends StatelessWidget {
  const SettingsNavigationTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.value,
    this.highlightValue = false,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? value;

  // true puts a light purple pill behind the value.
  final bool highlightValue;

  @override
  Widget build(BuildContext context) {
    final color = value == null ? AppColors.black : settingsPurple;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: SettingsText(title: title, subtitle: subtitle),
            ),
            const SizedBox(width: 12),
            Container(
              padding: highlightValue
                  ? const EdgeInsets.fromLTRB(10, 3, 6, 3)
                  : EdgeInsets.zero,
              decoration: BoxDecoration(
                color: highlightValue ? settingsTint : null,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  if (value != null)
                    Padding(
                      padding: const EdgeInsets.only(right: 4),
                      child: Text(
                        value!,
                        style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  Icon(Icons.chevron_right, size: 18, color: color),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
