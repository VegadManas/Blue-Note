import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ShareProfileScreen extends StatelessWidget {
  const ShareProfileScreen({super.key, this.profile});

  final ProfileData? profile;

  static const _qrPath = 'assets/icons/share_qr_icon_for_now.svg';
  static const _purple = Color(0xFF7B2FE0);
  static const _text = Color(0xFF1F1A29);

  static const _friends = [
    ('Kenji', 'assets/images/popular/creator_1.jpg'),
    ('Sara', 'assets/images/popular/creator_2.jpg'),
    ('Milo', 'assets/images/popular/creator_3.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    final data = profile ?? Get.arguments as ProfileData?;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppHeader(
              title: '',
              height: 52,
              backgroundColor: Colors.white,
              leading: IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.close, color: _text),
              ),
              actions: [
                IconButton(
                  onPressed: () {}, // Open scanner later.
                  icon: const Icon(Icons.qr_code_scanner, color: _purple),
                ),
              ],
              showActionButton: false,
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primary,
                      AppColors.gmerger,
                      AppColors.primary2,
                    ],
                    stops: [0, 0.55, 1],
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Column(
                    children: [
                      // Scrolls on short screens.
                      Expanded(
                        child: Center(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.all(24),
                            child: _width(
                              360,
                              Column(
                                children: [
                                  _qrCard(data),
                                  const SizedBox(height: 24),
                                  _actions(),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: _width(420, _friendsCard()),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Keeps cards from stretching on PC.
  Widget _width(double max, Widget child) => Center(
    heightFactor: 1,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: max),
      child: child,
    ),
  );

  Widget _qrCard(ProfileData? data) {
    final handle = data == null
        ? '@LINNEA.NOTES'
        : '@${data.name.trim().replaceAll(' ', '.')}'.toUpperCase();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      decoration: _cardDecoration(Colors.white),
      child: Column(
        children: [
          SizedBox(
            width: 210,
            height: 210,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(_qrPath, width: 210, height: 210),

                Container(
                  width: 48,
                  height: 48,
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: ClipOval(
                      child: AppImage(
                        data?.avatarImage ??
                            'assets/images/profiles/profile_1.jpg',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            handle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: _text,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'BlueNote ID: ${data?.userId ?? '9482014'}',
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _actions() {
    Widget action(IconData icon, String label, Color color) => Expanded(
      child: InkWell(
        onTap: () {}, // Add the action here later.
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(color: _text, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          action(Icons.share_outlined, 'Share profile', _purple),
          action(Icons.link, 'Copy link', const Color(0xFF00699B)),
          action(Icons.file_download_outlined, 'Download', _text),
        ],
      ),
    );
  }

  Widget _friendsCard() {
    Widget friend(String name, Widget picture) => Expanded(
      child: Column(
        children: [
          SizedBox(width: 44, height: 44, child: ClipOval(child: picture)),
          const SizedBox(height: 4),
          Text(name, style: const TextStyle(color: _text, fontSize: 12)),
        ],
      ),
    );

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: _cardDecoration(const Color(0xF5FFFFFF)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Send to friends',
            style: TextStyle(
              color: _text,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final (name, image) in _friends)
                friend(name, AppImage(image)),
              friend(
                'More',
                const ColoredBox(
                  color: Color(0xFFF5E8FA),
                  child: Icon(Icons.more_horiz, color: _text),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  BoxDecoration _cardDecoration(Color color) => BoxDecoration(
    color: color,
    borderRadius: BorderRadius.circular(24),
    boxShadow: const [
      BoxShadow(color: Color(0x26000000), blurRadius: 18, offset: Offset(0, 8)),
    ],
  );
}
