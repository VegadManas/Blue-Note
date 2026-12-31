import 'package:bluenote/screens/setting/widgets/settings_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// Card where only one option can be picked.
class SettingsOptionSelector extends StatelessWidget {
  const SettingsOptionSelector({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
  });

  final List<String> options;
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SettingsCard(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 2),
          child: Column(
            children: [for (final option in options) _buildOption(option)],
          ),
        ),
      ],
    );
  }

  Widget _buildOption(String option) {
    final isSelected = option == selected;
    final color = isSelected ? AppColors.white : AppColors.black;
    final radius = BorderRadius.circular(14);

    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Ink(
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: isSelected ? settingsGradient : null,
          color: isSelected ? null : settingsTint,
        ),
        child: InkWell(
          borderRadius: radius,
          onTap: () => onChanged(option),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    option,
                    style: settingsTitleStyle.copyWith(color: color),
                  ),
                ),
                Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: 18,
                  color: color,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
