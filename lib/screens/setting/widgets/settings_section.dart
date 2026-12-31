import 'package:bluenote/screens/setting/widgets/settings_card.dart';
import 'package:material_ui/material_ui.dart';

// A small grey label (VIEWING, SAVING...) with content under it.
class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    required this.label,
    required this.child,
    this.title,
    this.subtitle = '',
  });

  final String label;
  final Widget child;

  // Optional heading between the label and the card.
  final String? title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              label.toUpperCase(),
              style: const TextStyle(
                color: settingsGrey,
                fontSize: 12,
                letterSpacing: 0.3,
              ),
            ),
          ),
          if (title != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
              child: SettingsText(title: title!, subtitle: subtitle),
            ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}
