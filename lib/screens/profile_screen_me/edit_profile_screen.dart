import 'package:bluenote/models/profile_data.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, this.profile});

  final ProfileData? profile;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  static const _purple = Color(0xFF8000CC);
  static const _border = Color(0xFFE6DAEE);
  static const _fieldFill = Color(0xFFFAEFFF);

  late final ProfileData? _profile =
      widget.profile ?? Get.arguments as ProfileData?;
  late final _name = TextEditingController(text: _profile?.name);
  late final _bio = TextEditingController(text: _profile?.bio);
  late final _location = TextEditingController(text: _profile?.location);
  final _occupation = TextEditingController();
  final _birthday = TextEditingController();
  String? _gender;

  @override
  void dispose() {
    for (final c in [_name, _bio, _location, _occupation, _birthday]) {
      c.dispose();
    }
    super.dispose();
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
        avatarImage: old.avatarImage,
        coverImage: old.coverImage,
        followingCount: old.followingCount,
        followersCount: old.followersCount,
        likesCount: old.likesCount,
        postCount: old.postCount,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7FF),
      body: SafeArea(
        child: Column(
          children: [
            _header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 28, 16, 24),
                child: _centered(_form()),
              ),
            ),
            _saveBar(),
          ],
        ),
      ),
    );
  }

  // Keeps the content from stretching on PC. Phones are full width.
  Widget _centered(Widget child) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: child,
    ),
  );

  Widget _header() {
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEAEAEA))),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () => Get.back(),
                icon: const Icon(Icons.arrow_back, color: Colors.black87),
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Edit profile',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 64,
            child: TextButton(
              onPressed: _save,
              child: const Text(
                'Done',
                style: TextStyle(color: _purple, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _form() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _picture(),
        const SizedBox(height: 20),
        _card([
          _section(
            'assets/icons/edit_profile_screen_icons/name_ppl.svg',
            'Name',
            _field(_name),
          ),
          _section(
            'assets/icons/edit_profile_screen_icons/bio_icon.svg',
            'Bio',
            _field(_bio, maxLines: 2, maxLength: 100),
            trailing: ValueListenableBuilder(
              valueListenable: _bio,
              builder: (_, value, _) => Text(
                '${value.text.characters.length}/100',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          ),
          _section(
            'assets/icons/edit_profile_screen_icons/location.svg',
            'Location',
            _field(_location),
          ),
          _section(
            'assets/icons/edit_profile_screen_icons/occupation.svg',
            'Occupation',
            _field(_occupation, hint: 'Your occupation'),
          ),
        ]),
        const Padding(
          padding: EdgeInsets.fromLTRB(4, 22, 4, 8),
          child: Text(
            'Personal information',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
        _card([
          _section(
            'assets/icons/edit_profile_screen_icons/gender.svg',
            'Gender',
            _genderField(),
          ),
          _section(
            'assets/icons/edit_profile_screen_icons/birthday.svg',
            'Birthday',
            _field(_birthday, hint: 'MM / DD / YYYY'),
          ),
        ]),
      ],
    );
  }

  Widget _picture() {
    final avatar = _profile?.avatarImage;

    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _purple, width: 2),
          ),
          child: ClipOval(
            child: avatar == null
                ? const Icon(Icons.person, size: 40)
                : AppImage(avatar),
          ),
        ),
        TextButton(
          onPressed: () {}, // Pick a new picture here later.
          child: const Text(
            'Edit picture',
            style: TextStyle(color: _purple, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _card(List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0) const Divider(height: 1, color: _border),
            rows[i],
          ],
        ],
      ),
    );
  }

  Widget _section(String icon, String label, Widget field, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
      child: Column(
        children: [
          Row(
            children: [
              SvgPicture.asset(icon, width: 15, height: 15),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
              const Spacer(),
              ?trailing,
            ],
          ),
          const SizedBox(height: 6),
          field,
        ],
      ),
    );
  }

  InputDecoration _decoration([String? hint]) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: _border),
    );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 14, color: Colors.black38),
      counterText: '',
      isDense: true,
      filled: true,
      fillColor: _fieldFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: _purple),
      ),
    );
  }

  Widget _field(
    TextEditingController controller, {
    String? hint,
    int maxLines = 1,
    int? maxLength,
  }) {
    return TextField(
      controller: controller,
      minLines: 1,
      maxLines: maxLines,
      maxLength: maxLength,
      style: const TextStyle(fontSize: 14),
      decoration: _decoration(hint),
    );
  }

  Widget _genderField() {
    return DropdownButtonFormField<String>(
      initialValue: _gender,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, size: 20),
      decoration: _decoration(),
      hint: const Text('Select gender', style: TextStyle(fontSize: 14)),
      items: [
        for (final g in ['Female', 'Male', 'Other', 'Prefer not to say'])
          DropdownMenuItem(
            value: g,
            child: Text(g, style: const TextStyle(fontSize: 14)),
          ),
      ],
      onChanged: (value) => setState(() => _gender = value),
    );
  }

  Widget _saveBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEAEAEA))),
      ),
      child: _centered(
        GestureDetector(
          onTap: _save,
          child: Container(
            height: 54,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(27),
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primary2],
              ),
            ),
            child: const Text(
              'Save Changes',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
