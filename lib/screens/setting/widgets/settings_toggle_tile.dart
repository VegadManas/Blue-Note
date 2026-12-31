import 'package:bluenote/screens/setting/widgets/settings_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class SettingsToggleTile extends StatelessWidget {
  const SettingsToggleTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      child: InkWell(
        onTap: () => onChanged(!value),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SettingsText(title: title, subtitle: subtitle),
              ),
              const SizedBox(width: 12),
              _buildSwitch(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitch() {
    const duration = Duration(milliseconds: 180);

    return AnimatedContainer(
      duration: duration,
      width: 58,
      height: 28,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: value ? settingsGradient : null,
        color: value ? null : const Color(0xFFD5CBCD),
        border: Border.all(
          color: value ? Colors.transparent : const Color(0xFFA99FA3),
        ),
      ),
      child: AnimatedAlign(
        duration: duration,
        alignment: value ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: value ? AppColors.white : const Color(0xFFE6E0E2),
          ),
        ),
      ),
    );
  }
}
