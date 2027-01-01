import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/screens/profile_screen_me/widgets/birthday_card.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_header.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:bluenote/widgets/local_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/gender_menu.dart';

const _icons = 'assets/icons/edit_profile_screen_icons';
const _peach = Color(0xFFFFDCC2); // not in AppColors

// Change how the top photo is shown.
// cover: fills the card and crops. contain: whole photo, may leave gaps.
const _photoFit = BoxFit.cover;
// Which part stays visible when cropped, for example Alignment.topCenter.
const _photoAlignment = Alignment.center;

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, this.profile});

  final ProfileData? profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final ProfileData? _profile =
      widget.profile ?? Get.arguments as ProfileData?;
  late final _name = TextEditingController(text: _profile?.name);
  late final _bio = TextEditingController(text: _profile?.bio);
  late final _location = TextEditingController(text: _profile?.location);
  final _occupation = TextEditingController();
  String? _gender;
  DateTime? _birthday;

  String? _newPhoto; // path of the photo picked here
  bool _picking = false;

  final _lavender = AppColors.chipBorder.withValues(alpha: 0.4);
  final _blue = AppColors.primary2.withValues(alpha: 0.25);

  @override
  void dispose() {
    for (final c in [_name, _bio, _location, _occupation]) {
      c.dispose();
    }
    super.dispose();
  }

  // Opens the gallery (a file window on desktop).
  Future<void> _pickPhoto() async {
    if (_picking) return; // ignore double taps
    _picking = true;
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 1600,
        imageQuality: 90,
      );
      // null means the person cancelled.
      if (photo != null && mounted) setState(() => _newPhoto = photo.path);
    } catch (error) {
      debugPrint('Photo pick failed: $error');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Couldn't open your photos")),
        );
      }
    } finally {
      _picking = false;
    }
  }

  // Sends the edited details back. Nothing is stored.
  void _save() {
    final old = _profile;
    if (old == null) return Get.back();

    final name = _name.text.trim();

    Get.back(
      result: ProfileData(
        name: name.isEmpty ? old.name : name,
        bio: _bio.text.trim(),
        location: _location.text.trim(),
        userId: old.userId,
        avatarImage: _newPhoto ?? old.avatarImage,
        coverImage: old.coverImage,
        followingCount: old.followingCount,
        followersCount: old.followersCount,
        likesCount: old.likesCount,
        postCount: old.postCount,
      ),
    );
  }

  String get _handle {
    final id = _profile?.userId ?? 'lina';
    return id.startsWith('@') ? id : '@$id';
  }

  // Desktop and large tablets get two columns.
  bool get _isWide => MediaQuery.sizeOf(context).width >= 900;

  // Keeps the content from stretching on tablets and PC.
  Widget _centered(Widget child) => Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: _isWide ? 1000 : 520),
      child: child,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Column(
          children: [
            // White across the screen, content lined up with the form.
            ColoredBox(
              color: AppColors.white,
              child: _centered(_buildHeader()),
            ),
            const Divider(height: 1, color: AppColors.border),
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.all(16),
                child: _centered(_buildForm()),
              ),
            ),
            _buildSaveBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return AppHeader(
      title: '', // the design has the title on the left
      height: 60,
      backgroundColor: AppColors.white,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back, size: 20),
          ),
          const SizedBox(width: 2),
          const Text(
            'Edit profile',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  // Phone: photo above the details. Wide: photo left, details right.
  Widget _buildForm() {
    if (!_isWide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RepaintBoundary(child: _buildPhoto()),
          _buildDetails(),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Padding(
            // Lines the photo up with the first card.
            padding: const EdgeInsets.only(top: 56),
            child: RepaintBoundary(child: _buildPhoto()),
          ),
        ),
        const SizedBox(width: 32),
        Expanded(flex: 3, child: _buildDetails()),
      ],
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _title('Profile details'),
        _card([
          _row(
            icon: _svg('name_ppl.svg'),
            color: _lavender,
            label: 'Name',
            value: _input(_name, bold: true, maxLength: 64),
            trailing: _counter(_name, 64),
          ),
          _row(
            icon: const Icon(Icons.alternate_email, size: 18),
            color: _blue,
            label: 'Username',
            value: Text(
              _handle,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 13,
                color: AppColors.button,
              ),
            ),
          ),
          _buildBio(),
          _row(
            icon: _svg('loction.svg'),
            color: _blue,
            label: 'Location',
            value: _input(_location, hint: 'Your location'),
          ),
          _row(
            icon: _svg('occupation.svg'),
            color: _lavender,
            label: 'Occupation',
            value: _input(_occupation, hint: 'Your occupation'),
          ),
        ]),
        _title('Personal information'),
        _card([
          Builder(
            // Gives the menu the position of this row.
            builder: (rowContext) => _row(
              icon: _svg('gender.svg'),
              color: _lavender,
              label: 'Gender',
              value: _valueText(_gender, 'Select gender'),
              trailing: const Icon(Icons.keyboard_arrow_down, size: 20),
              onTap: () async {
                final picked = await showGenderMenu(rowContext, _gender);
                if (picked != null && mounted) {
                  setState(() => _gender = picked);
                }
              },
            ),
          ),
          _row(
            icon: _svg('birthday.svg'),
            color: _peach,
            label: 'Birthday',
            value: _valueText(
              _birthday == null ? null : formatDate(_birthday!),
              'DD / MM / YYYY',
            ),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () async {
              FocusScope.of(context).unfocus();
              final picked = await showBirthdayCalendar(context, _birthday);
              if (picked != null && mounted) {
                setState(() => _birthday = picked);
              }
            },
          ),
        ]),
      ],
    );
  }

  Widget _buildPhoto() {
    final avatar = _newPhoto ?? _profile?.avatarImage;

    return AspectRatio(
      // Taller on desktop, where it has its own column.
      aspectRatio: _isWide ? 4 / 5 : 358 / 224,
      child: Container(
        clipBehavior: Clip.antiAlias,
        foregroundDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        decoration: BoxDecoration(
          color: AppColors.chipBorder,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // The picture sent from the profile screen.
            if (avatar != null) _image(avatar),
            // Darkens the bottom so the white name can be read.
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.black.withValues(alpha: 0.5),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: GestureDetector(
                onTap: _pickPhoto,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.black.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/camera-01.svg',
                        width: 15,
                        height: 15,
                        colorFilter: const ColorFilter.mode(
                          AppColors.white,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Text(
                        'Change photo',
                        style: TextStyle(color: AppColors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 16,
              right: 16,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder(
                    valueListenable: _name,
                    builder: (_, name, _) => Text(
                      name.text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Text(
                    _handle,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontFamily: 'monospace',
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Loads the photo at about its on-screen width to save memory.
  Widget _image(String path) {
    return LayoutBuilder(
      builder: (context, constraints) => Image(
        // Only the width is limited, so the photo is never squashed.
        image: ResizeImage(
          imageProviderFor(path),
          width: (constraints.maxWidth * MediaQuery.devicePixelRatioOf(context))
              .round(),
        ),
        fit: _photoFit,
        alignment: _photoAlignment,
        gaplessPlayback: true,
      ),
    );
  }

  Widget _title(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 24, 4, 10),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _card(List<Widget> rows) {
    return Material(
      color: AppColors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: AppColors.border),
            rows[i],
          ],
        ],
      ),
    );
  }

  Widget _svg(String file, [double size = 17]) =>
      SvgPicture.asset('$_icons/$file', width: size, height: size);

  Widget _circle(Widget icon, Color color, [double size = 36]) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    child: icon,
  );

  Widget _label(String text) =>
      Text(text, style: const TextStyle(fontSize: 12, color: AppColors.muted));

  Widget _row({
    required Widget icon,
    required Color color,
    required String label,
    required Widget value,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            _circle(icon, color),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [_label(label), value],
              ),
            ),
            ?trailing,
          ],
        ),
      ),
    );
  }

  Widget _valueText(String? value, String hint) => Text(
    value ?? hint,
    style: TextStyle(
      fontSize: 14,
      color: value == null ? AppColors.hint : AppColors.black,
    ),
  );

  // Text field with no box, so it looks like plain text in the row.
  Widget _input(
    TextEditingController controller, {
    String? hint,
    bool bold = false,
    int? maxLength,
  }) {
    return TextField(
      controller: controller,
      maxLength: maxLength,
      style: TextStyle(
        fontSize: bold ? 16 : 14,
        fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
      ),
      decoration: InputDecoration.collapsed(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.hint),
      ).copyWith(counterText: ''),
    );
  }

  Widget _counter(TextEditingController controller, int max) {
    return ValueListenableBuilder(
      valueListenable: controller,
      builder: (_, value, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: _lavender,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          '${value.text.characters.length.toString().padLeft(2, '0')}/$max',
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.button,
          ),
        ),
      ),
    );
  }

  Widget _buildBio() {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(22),
      borderSide: const BorderSide(color: AppColors.border),
    );

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              _circle(_svg('bio_icon.svg', 13), _lavender, 28),
              const SizedBox(width: 8),
              _label('Bio'),
              const Spacer(),
              _counter(_bio, 100),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _bio,
            minLines: 2,
            maxLines: 3,
            maxLength: 100,
            style: const TextStyle(fontSize: 14, height: 1.4),
            decoration: InputDecoration(
              hintText: 'Write about yourself',
              counterText: '',
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 11,
              ),
              enabledBorder: border,
              focusedBorder: border.copyWith(
                borderSide: const BorderSide(color: AppColors.button),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: _centered(
        // Bottom right on desktop, full width on phones.
        Align(
          alignment: Alignment.centerRight,
          child: GradientPillButton(
            label: 'Save Changes',
            onTap: _save,
            height: 44,
            width: _isWide ? 240 : double.infinity,
            fontSize: 14,
            fontWeight: FontWeight.w700,
            colors: const [AppColors.button, AppColors.link],
          ),
        ),
      ),
    );
  }
}
