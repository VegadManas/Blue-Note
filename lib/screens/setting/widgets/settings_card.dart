import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// Colours and text styles shared by all settings widgets.
const settingsGradient = LinearGradient(
  colors: [AppColors.primary, AppColors.primary2],
);
const settingsPurple = Color(0xFF7600CC);
const settingsTint = Color(0xFFFAF0FF);
const settingsBorder = Color(0xFFEDE7F0);
const settingsBackground = Color(0xFFFCF8FD);
const settingsGrey = Color(0xFF55505C);

const settingsTitleStyle = TextStyle(
  color: AppColors.black,
  fontSize: 13,
  fontWeight: FontWeight.w700,
);
const settingsSubtitleStyle = TextStyle(
  color: settingsGrey,
  fontSize: 12,
  height: 1.35,
);

// White rounded card. A thin line is added between the children.
class SettingsCard extends StatelessWidget {
  const SettingsCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: AppColors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: settingsBorder),
        ),
        child: Column(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0)
                const Divider(
                  height: 1,
                  indent: 16,
                  endIndent: 16,
                  color: settingsBorder,
                ),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

// Title and description used on the left side of a row.
class SettingsText extends StatelessWidget {
  const SettingsText({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: settingsTitleStyle),
        const SizedBox(height: 2),
        Text(subtitle, style: settingsSubtitleStyle),
      ],
    );
  }
}
