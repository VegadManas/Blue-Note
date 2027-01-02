/*
 Dark gradient top part of the Profile screen: menu, "Change Background" and
 share buttons, profile picture with a "+" badge, name, BlueNote ID, location
 chip, bio, the three counts (Following, Followers, Likes) and the Edit
 Profile button. If ProfileData.coverImage is set it is shown behind the
 content with a dark fade, otherwise a plain gradient is used. It draws
 behind the status bar, so it adds the top safe area itself. Everything comes
 from ProfileData, every button has a callback.
 Tapping the picture calls onAvatarTap (opens the story), tapping the "+"
 badge calls onAddPhotoTap. The picture has a ring only when this user has an
 active story.
 isOwnProfile (default true) switches the buttons: false is another user's
 profile, which has no "+" badge, no Change Background and no Edit Profile and
 shows a Following / Message row instead (onFollowTap, onMessageTap,
 isFollowing).
*/
import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/models/story_item.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/screens/home_screen/home_screen.dart' show mockStories;
import 'package:bluenote/widgets/follow_button.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    this.onMenuTap,
    this.onShareTap,
    this.onChangeBackgroundTap,
    this.onAvatarTap,
    this.onAddPhotoTap,
    this.onEditProfileTap,
    this.isOwnProfile = true,
    this.isFollowing = false,
    this.onFollowTap,
    this.onMessageTap,
  });

  final ProfileData profile;
  final VoidCallback? onMenuTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onChangeBackgroundTap;
  final VoidCallback? onAvatarTap;
  final VoidCallback? onAddPhotoTap;
  final VoidCallback? onEditProfileTap;
  final bool isOwnProfile;
  final bool isFollowing;
  final VoidCallback? onFollowTap;
  final VoidCallback? onMessageTap;

  static const _glass = Color(0x33FFFFFF);
  static const _shareIcon = 'assets/icons/share.svg';

  // Your story: the "add" item has story pictures (a new user has none).
  // Other users: their name is in the story list. Use the API flag later.
  bool get _hasStory {
    if (isOwnProfile) {
      return !profile.isNewUser &&
          mockStories.any(
            (story) =>
                story.status == StoryStatus.add &&
                story.additionalImagePaths.isNotEmpty,
          );
    }
    return mockStories.any(
      (story) => story.status != StoryStatus.add && story.label == profile.name,
    );
  }

  String _formatCount(int value) {
    if (value < 1000) return value.toString();
    final text = (value / 1000).toStringAsFixed(1);
    return '${text.endsWith('.0') ? text.substring(0, text.length - 2) : text}k';
  }

  @override
  Widget build(BuildContext context) {
    // Text here follows the phone setting, up to 1.3x.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Builder(builder: _buildContent),
    );
  }

  Widget _buildContent(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Stack(
      children: [
        Positioned.fill(child: _buildBackground()),
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(
            8,
            MediaQuery.paddingOf(context).top + 4,
            isDesktop ? 32 : 16,
            isDesktop ? 32 : 20,
          ),
          child: isDesktop
              ? _buildDesktop()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTopRow(),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildProfileRow(),
                          const SizedBox(height: 14),
                          Text(
                            profile.bio,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 14,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 16),
                          _buildStatsRow(),
                          if (!isOwnProfile) ...[
                            const SizedBox(height: 16),
                            _buildActionButtons(),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  // PC: background and share at the top, details on the left.
  Widget _buildDesktop() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (isOwnProfile) ...[
                _buildBackgroundButton(),
                const SizedBox(width: 8),
              ],
              _buildShareButton(),
            ],
          ),
        ),
        const SizedBox(height: 100),
        Padding(
          padding: const EdgeInsets.only(left: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileRow(
                  nameAction: isOwnProfile ? _buildEditButton() : null,
                ),
                const SizedBox(height: 14),
                Text(
                  profile.bio,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 14,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 16),
                _buildStats(),
                if (!isOwnProfile) ...[
                  const SizedBox(height: 16),
                  _buildActionButtons(),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBackground() {
    final cover = profile.coverImage;

    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primary, AppColors.primary2],
            ),
          ),
        ),
        if (cover != null) ...[
          AppImage(cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x99000000), Color(0xCC000000)],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTopRow() {
    return Row(
      children: [
        IconButton(
          onPressed: onMenuTap,
          color: AppColors.white,
          icon: const Icon(Icons.menu),
        ),
        const Spacer(),
        if (isOwnProfile) ...[
          _buildBackgroundButton(),
          const SizedBox(width: 4),
        ],
        _buildShareButton(),
      ],
    );
  }

  Widget _buildBackgroundButton() {
    return GestureDetector(
      onTap: onChangeBackgroundTap ?? () => Get.toNamed(AppRoutes.chagneback),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: _glass,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0x66FFFFFF)),
        ),
        child: const Text(
          'Change Background',
          style: TextStyle(color: AppColors.white, fontSize: 15),
        ),
      ),
    );
  }

  Widget _buildShareButton() {
    return IconButton(
      onPressed:
          onShareTap ??
          () => Get.toNamed(AppRoutes.shareprofile, arguments: profile),
      icon: SvgPicture.asset(
        _shareIcon,
        width: 24,
        height: 24,
        colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
      ),
    );
  }

  // The round picture opens the story, the "+" badge adds a photo.
  Widget _buildAvatar() {
    return SizedBox(
      width: 84,
      height: 84,
      child: Stack(
        children: [
          GestureDetector(
            onTap: onAvatarTap,
            child: SizedBox(width: 80, height: 80, child: _buildPicture()),
          ),
          if (isOwnProfile)
            Positioned(
              right: 0,
              bottom: 0,
              child: GestureDetector(
                onTap: onAddPhotoTap,
                child: Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.add,
                    size: 18,
                    color: AppColors.button,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Story: gradient ring with a see-through gap. No story: only the picture.
  Widget _buildPicture() {
    final picture = ClipOval(
      child: SizedBox.expand(child: AppImage(profile.avatarImage)),
    );
    if (!_hasStory) return picture;

    // 3px ring + 2px gap, so the picture keeps its size.
    return CustomPaint(
      painter: const _StoryRingPainter(),
      child: Padding(padding: const EdgeInsets.all(5), child: picture),
    );
  }

  Widget _buildProfileRow({Widget? nameAction}) {
    return Row(
      children: [
        _buildAvatar(),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      profile.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (nameAction != null) ...[
                    const SizedBox(width: 16),
                    nameAction,
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    'BlueNote ID: ${profile.userId}',
                    style: const TextStyle(
                      color: Color(0xD9FFFFFF),
                      fontSize: 13,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: _glass,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      profile.location,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStats() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _Stat(value: _formatCount(profile.followingCount), label: 'Following'),
        const SizedBox(width: 22),
        _Stat(value: _formatCount(profile.followersCount), label: 'Followers'),
        const SizedBox(width: 22),
        _Stat(value: _formatCount(profile.likesCount), label: 'Likes'),
      ],
    );
  }

  // Statistics no longer shrink to fit beside the Edit Profile button.
  Widget _buildStatsRow() {
    return Row(
      children: [
        // Counts shrink only if they cannot fit beside the button.
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: _buildStats(),
          ),
        ),
        if (isOwnProfile) ...[const SizedBox(width: 8), _buildEditButton()],
      ],
    );
  }

  // Other user's profile: "Following" and "Message".
  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: FollowButton(
            isFollowing: isFollowing,
            onTap: onFollowTap,
            height: 40,
            fontSize: 15,
            horizontalPadding: 17,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: onMessageTap,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0x59FFFFFF),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0x66FFFFFF)),
              ),
              child: const _ActionLabel(
                text: 'Message',
                color: AppColors.white,
                size: 17,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEditButton() {
    return GestureDetector(
      onTap: onEditProfileTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: _glass,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x66FFFFFF)),
        ),
        child: const Center(
          widthFactor: 1,
          child: Text(
            'Edit Profile',
            style: TextStyle(
              color: AppColors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

// Draws only the gradient story ring. The middle stays transparent.
class _StoryRingPainter extends CustomPainter {
  const _StoryRingPainter();

  static const double _width = 3;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _width
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.button, AppColors.primary2],
      ).createShader(rect);

    canvas.drawOval(rect.deflate(_width / 2), paint);
  }

  @override
  bool shouldRepaint(covariant _StoryRingPainter oldDelegate) => false;
}

class _ActionLabel extends StatelessWidget {
  const _ActionLabel({required this.text, required this.color, this.size = 15});

  final String text;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: color,
            fontSize: size,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: TextStyle(
            color: AppColors.white,
            fontSize: (MediaQuery.sizeOf(context).width * 0.05).clamp(
              18.0,
              24.0,
            ),
            fontWeight: FontWeight.w600,
          ),
        ),
        const Text('', style: TextStyle(fontSize: 0)),
        Text(
          label,
          style: TextStyle(
            color: Color(0xCCFFFFFF),
            fontSize: (MediaQuery.sizeOf(context).width * 0.035).clamp(
              12.0,
              16.0,
            ),
          ),
        ),
      ],
    );
  }
}
