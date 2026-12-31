import 'dart:math' as math;
import 'dart:ui' show PointerDeviceKind;

import 'package:bluenote/screens/setting/widgets/settings_card.dart';
import 'package:bluenote/screens/setting/widgets/settings_navigation_tile.dart';
import 'package:bluenote/screens/setting/widgets/settings_option_selector.dart';
import 'package:bluenote/screens/setting/widgets/settings_section.dart';
import 'package:bluenote/screens/setting/widgets/settings_toggle_tile.dart';
import 'package:bluenote/theme/app_colors.dart';

import 'package:bluenote/widgets/app_header.dart';
import 'package:material_ui/material_ui.dart';

class StorySettingsScreen extends StatefulWidget {
  const StorySettingsScreen({super.key});

  @override
  State<StorySettingsScreen> createState() => _StorySettingsScreenState();
}

class _StorySettingsScreenState extends State<StorySettingsScreen> {
  // Content never gets wider than this on tablets and desktops.
  static const double _maxWidth = 600;

  // Mock values. Load and save these with the API later.
  String _replies = 'Everyone';
  bool _saveToGallery = false;
  bool _saveToArchive = true;
  bool _shareToStory = true;
  bool _shareToMessages = true;
  bool _shareToApps = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: settingsBackground,
      body: SafeArea(
        child: Column(
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: _maxWidth),
                child: AppHeader(
                  title: 'Story',
                  titleSize: 18,
                  titleColor: AppColors.black, // plain title, no gradient
                  backgroundColor: settingsBackground,
                  leading: IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    style: IconButton.styleFrom(backgroundColor: settingsTint),
                    icon: const Icon(Icons.arrow_back, size: 20),
                  ),
                  actionText: 'Done',
                  onActionTap: () => Navigator.of(context).maybePop(),
                ),
              ),
            ),
            const Divider(height: 1, color: settingsBorder),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Side space centres the cards, and the whole width
                  // still scrolls with a mouse wheel.
                  final side = math.max(
                    16.0,
                    (constraints.maxWidth - _maxWidth) / 2,
                  );
                  return ScrollConfiguration(
                    // Allows drag scrolling with a mouse too.
                    behavior: ScrollConfiguration.of(
                      context,
                    ).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
                    child: ListView(
                      padding: EdgeInsets.fromLTRB(side, 16, side, 12),
                      children: [
                        SettingsSection(
                          label: 'Viewing',
                          child: SettingsCard(
                            children: [
                              SettingsNavigationTile(
                                title: 'Hide story from',
                                subtitle: 'Hide your story and live videos from specific people.',
                                value: '0 people',
                                onTap: () {}, // TODO: open people list
                              ),
                              SettingsNavigationTile(
                                title: 'Close friends',
                                subtitle: 'Share your story only with specific people.',
                                value: '15 people',
                                highlightValue: true,
                                onTap: () {}, // TODO: open close friends
                              ),
                            ],
                          ),
                        ),
                        SettingsSection(
                          label: 'Replying',
                          title: 'Allow message replies',
                          subtitle: 'Choose who can reply to your story.',
                          child: SettingsOptionSelector(
                            options: const [
                              'Everyone',
                              'People you follow',
                              'Off',
                            ],
                            selected: _replies,
                            onChanged: (v) => setState(() => _replies = v),
                          ),
                        ),
                        SettingsSection(
                          label: 'Commenting',
                          child: SettingsCard(
                            children: [
                              SettingsNavigationTile(
                                title: 'Allow comments',
                                subtitle: 'Choose who can leave comments on your story.',
                                onTap: () {}, // TODO: open comment settings
                              ),
                            ],
                          ),
                        ),
                        SettingsSection(
                          label: 'Saving',
                          child: SettingsCard(
                            children: [
                              SettingsToggleTile(
                                title: 'Save story to Gallery',
                                subtitle: "Automatically save your story to your phone's gallery.",
                                value: _saveToGallery,
                                onChanged: (v) =>
                                    setState(() => _saveToGallery = v),
                              ),
                              SettingsToggleTile(
                                title: 'Save story to archive',
                                subtitle: 'Automatically save photos and videos to your private BlueNote archive.',
                                value: _saveToArchive,
                                onChanged: (v) =>
                                    setState(() => _saveToArchive = v),
                              ),
                            ],
                          ),
                        ),
                        SettingsSection(
                          label: 'Sharing',
                          child: SettingsCard(
                            children: [
                              SettingsToggleTile(
                                title: 'Allow sharing to story',
                                subtitle: 'Other people can add your feed notes and reels to their stories with credit.',
                                value: _shareToStory,
                                onChanged: (v) =>
                                    setState(() => _shareToStory = v),
                              ),
                              SettingsToggleTile(
                                title: 'Allow sharing to messages',
                                subtitle: 'Let others share photos and videos from your story in a direct message.',
                                value: _shareToMessages,
                                onChanged: (v) =>
                                    setState(() => _shareToMessages = v),
                              ),
                              SettingsToggleTile(
                                title: 'Share story to connected apps',
                                subtitle: 'Automatically cross-post your BlueNote story to linked social accounts.',
                                value: _shareToApps,
                                onChanged: (v) =>
                                    setState(() => _shareToApps = v),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
