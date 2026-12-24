/*
 Side menu. From top to bottom: profile header (picture, name, handle, QR and
 close), search field, scrolling list (Accounts Center, the menu sections and
 the Switch accounts / Log out card) and a fixed bottom row (Scan, Help Center,
 Settings). It is shared, so it is created once on MainScreen and opened from
 any header with Scaffold.of(context).openDrawer().
 Profile values are constructor parameters so an API can supply them later.
 All SVG paths are in DrawerIcons. Switch accounts and Log out use built-in
 icons, set in DrawerMenuGroup.
 Only "Log out" does something, it goes back to the login screen.
*/
import 'package:bluenote/models/drawer_menu_item.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/widgets/drawer_menu_group.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class DrawerIcons {
  DrawerIcons._();

  static const _path = 'assets/icons/drawers_icons';

  // Header
  static const qrCode = '$_path/qr_code.svg';
  static const close = '$_path/cencle_icon.svg';

  // Creator & Discovery
  static const discoverFriends = '$_path/Container.svg';
  static const creatorCenter = '$_path/cc.svg';

  // How you use BlueNote
  static const archive = '$_path/archive.svg';
  static const activity = '$_path/activity.svg';
  static const notification = '$_path/notificaion.svg';
  static const timeManagement = '$_path/time_management.svg';
  static const history = '$_path/history.svg';

  // Who can see your content
  static const accountPrivacy = '$_path/ap.svg';
  static const closeFriends = '$_path/cf.svg';
  static const blocked = '$_path/blocked.svg';

  // How others can interact with you
  static const messageReplies = '$_path/messge.svg';
  static const tags = '$_path/tags.svg';
  static const comments = '$_path/comments.svg';
  static const sharing = '$_path/sharring.svg';
  static const restricted = '$_path/restricted.svg';

  // What you see
  static const muted = '$_path/muteed.svg';
  static const contentPreferences = '$_path/contetprep.svg';
  static const likeCounts = '$_path/dislike.svg';

  // Your app and media
  static const devicePermissions = '$_path/dp.svg';
  static const accessibility = '$_path/accessbllity.svg';
  static const language = '$_path/language.svg';

  // Orders & community
  static const orders = '$_path/order.svg';
  static const cart = '$_path/cart.svg';
  static const wallet = '$_path/wallet.svg';
  static const communityRules = '$_path/community rules.svg';

  // Bottom bar
  static const scan = '$_path/scan-qr-code.svg';
  static const helpCenter = '$_path/help center.svg';
  static const settings = '$_path/setting.svg';
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    this.name = 'Linnea',
    this.handle = '@linnea.notes',
    this.userId = '9482014',
    this.profileImage = 'assets/images/profiles/profile_1.jpg',
    this.accountsCenterImage = 'assets/images/accountcenter.png',
  });

  final String name;
  final String handle;
  final String userId;
  final String profileImage;
  final String accountsCenterImage;

  List<DrawerMenuSection> get _sections => const [
    DrawerMenuSection(
      title: 'Creator & Discovery',
      items: [
        DrawerMenuItem(
          title: 'Discover Friends',
          iconPath: DrawerIcons.discoverFriends,
        ),
        DrawerMenuItem(
          title: 'Creator Center',
          iconPath: DrawerIcons.creatorCenter,
        ),
      ],
    ),
    DrawerMenuSection(
      title: 'How you use BlueNote',
      items: [
        DrawerMenuItem(title: 'Archive', iconPath: DrawerIcons.archive),
        DrawerMenuItem(title: 'Your activity', iconPath: DrawerIcons.activity),
        DrawerMenuItem(
          title: 'Notification',
          iconPath: DrawerIcons.notification,
        ),
        DrawerMenuItem(
          title: 'Time management',
          iconPath: DrawerIcons.timeManagement,
          trailingText: '1h 24m',
        ),
        DrawerMenuItem(title: 'History', iconPath: DrawerIcons.history),
      ],
    ),
    DrawerMenuSection(
      title: 'Who can see your content',
      items: [
        DrawerMenuItem(
          title: 'Account privacy',
          iconPath: DrawerIcons.accountPrivacy,
          trailingText: 'Public',
        ),
        DrawerMenuItem(
          title: 'Close Friends',
          iconPath: DrawerIcons.closeFriends,
          trailingText: '14',
        ),
        DrawerMenuItem(
          title: 'Blocked',
          iconPath: DrawerIcons.blocked,
          trailingText: '2',
        ),
      ],
    ),
    DrawerMenuSection(
      title: 'How others can interact with you',
      items: [
        DrawerMenuItem(
          title: 'Message and story replies',
          iconPath: DrawerIcons.messageReplies,
        ),
        DrawerMenuItem(title: 'Tags and mentions', iconPath: DrawerIcons.tags),
        DrawerMenuItem(title: 'Comments', iconPath: DrawerIcons.comments),
        DrawerMenuItem(
          title: 'Sharing and reuse',
          iconPath: DrawerIcons.sharing,
        ),
        DrawerMenuItem(title: 'Restricted', iconPath: DrawerIcons.restricted),
      ],
    ),
    DrawerMenuSection(
      title: 'What you see',
      items: [
        DrawerMenuItem(title: 'Muted', iconPath: DrawerIcons.muted),
        DrawerMenuItem(
          title: 'Content preferences',
          iconPath: DrawerIcons.contentPreferences,
        ),
        DrawerMenuItem(
          title: 'Like and share counts',
          iconPath: DrawerIcons.likeCounts,
        ),
      ],
    ),
    DrawerMenuSection(
      title: 'Your app and media',
      items: [
        DrawerMenuItem(
          title: 'Device permissions',
          iconPath: DrawerIcons.devicePermissions,
        ),
        DrawerMenuItem(
          title: 'Accessibility',
          iconPath: DrawerIcons.accessibility,
        ),
        DrawerMenuItem(
          title: 'Language and translation',
          iconPath: DrawerIcons.language,
        ),
      ],
    ),
    DrawerMenuSection(
      title: 'Orders & community',
      items: [
        DrawerMenuItem(title: 'Orders', iconPath: DrawerIcons.orders),
        DrawerMenuItem(title: 'Cart', iconPath: DrawerIcons.cart),
        DrawerMenuItem(title: 'Wallet', iconPath: DrawerIcons.wallet),
        DrawerMenuItem(
          title: 'Community Rules',
          iconPath: DrawerIcons.communityRules,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.sizeOf(context).width >= 600
          ? 360
          : MediaQuery.sizeOf(context).width * 0.84,
      backgroundColor: AppColors.offWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildSearch(),
            const Divider(height: 1, color: AppColors.border),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                children: [
                  _buildAccountsCenter(),
                  for (final section in _sections)
                    DrawerMenuGroup(title: section.title, items: section.items),
                  const SizedBox(height: 20),
                  DrawerMenuGroup(
                    items: [
                      const DrawerMenuItem(
                        title: 'Switch accounts',
                        iconPath: '',
                        style: DrawerItemStyle.accent,
                      ),
                      DrawerMenuItem(
                        title: 'Log out',
                        iconPath: '',
                        style: DrawerItemStyle.danger,
                        onTap: () => Get.offAllNamed(AppRoutes.login),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 10),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.button, width: 2),
            ),
            child: ClipOval(child: AppImage(profileImage)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '$handle \u00B7 ID: $userId',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12.5,
                  ),
                ),
              ],
            ),
          ),
          SvgPicture.asset(DrawerIcons.qrCode, width: 24, height: 24),
          const SizedBox(width: 4),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: SvgPicture.asset(DrawerIcons.close, width: 24, height: 24),
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: color),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Search settings & activity',
          hintStyle: const TextStyle(color: AppColors.hint, fontSize: 14),
          prefixIcon: const Icon(Icons.search, size: 20, color: AppColors.text),
          isDense: true,
          filled: true,
          fillColor: AppColors.chipBackground,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          enabledBorder: border(AppColors.chipBorder),
          focusedBorder: border(AppColors.button),
        ),
      ),
    );
  }

  Widget _buildAccountsCenter() {
    return Material(
      color: AppColors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: AppColors.chipBorder.withValues(alpha: 0.6)),
      ),
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              SizedBox(
                width: 44,
                height: 44,
                child: ClipOval(child: AppImage(accountsCenterImage)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Accounts Center',
                      style: TextStyle(
                        color: AppColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Password, security, personal details',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: AppColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 20, color: AppColors.text),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _BottomAction(label: 'Scan', iconPath: DrawerIcons.scan),
          _BottomAction(label: 'Help Center', iconPath: DrawerIcons.helpCenter),
          _BottomAction(label: 'Settings', iconPath: DrawerIcons.settings),
        ],
      ),
    );
  }
}

class _BottomAction extends StatelessWidget {
  const _BottomAction({required this.label, required this.iconPath});

  final String label;
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(iconPath, width: 24, height: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
