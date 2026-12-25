/*
 Dark gradient top part of the Profile screen: menu, "Change Background" and
 share buttons, profile picture with a "+" badge, name, BlueNote ID, location
 chip, bio, the three counts (Following, Followers, Likes) and the Edit
 Profile button. It draws behind the status bar, so it adds the top safe area
 itself. Everything comes from ProfileData, every button has a callback.
*/
import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    this.onMenuTap,
    this.onShareTap,
    this.onChangeBackgroundTap,
    this.onAddPhotoTap,
    this.onEditProfileTap,
  });

  final ProfileData profile;
  final VoidCallback? onMenuTap;
  final VoidCallback? onShareTap;
  final VoidCallback? onChangeBackgroundTap;
  final VoidCallback? onAddPhotoTap;
  final VoidCallback? onEditProfileTap;

  static const _glass = Color(0x33FFFFFF);
  static const _shareIcon = 'assets/icons/share.svg';

  String _formatCount(int value) {
    if (value < 1000) return value.toString();
    final text = (value / 1000).toStringAsFixed(1);
    return '${text.endsWith('.0') ? text.substring(0, text.length - 2) : text}k';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        8,
        MediaQuery.paddingOf(context).top + 4,
        16,
        20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primary2],
        ),
      ),
      child: Column(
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
              ],
            ),
          ),
        ],
      ),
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
        GestureDetector(
          onTap: onChangeBackgroundTap,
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
        ),
        const SizedBox(width: 4),
        IconButton(
          onPressed: onShareTap,
          icon: SvgPicture.asset(
            _shareIcon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              AppColors.white,
              BlendMode.srcIn,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileRow() {
    return Row(
      children: [
        GestureDetector(
          onTap: onAddPhotoTap,
          child: SizedBox(
            width: 84,
            height: 84,
            child: Stack(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 3),
                  ),
                  child: ClipOval(child: AppImage(profile.avatarImage)),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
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
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                profile.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                ),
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

  Widget _buildStatsRow() {
    return Row(
      children: [
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                _Stat(
                  value: _formatCount(profile.followingCount),
                  label: 'Following',
                ),
                const SizedBox(width: 22),
                _Stat(
                  value: _formatCount(profile.followersCount),
                  label: 'Followers',
                ),
                const SizedBox(width: 22),
                _Stat(value: _formatCount(profile.likesCount), label: 'Likes'),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        const Spacer(),
        GestureDetector(
          onTap: onEditProfileTap,
          child: Container(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: _glass,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0x66FFFFFF)),
            ),
            child: const Text(
              'Edit Profile',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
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
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 30,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Color(0xCCFFFFFF), fontSize: 13),
        ),
      ],
    );
  }
}
