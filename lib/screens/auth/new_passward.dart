import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../../routes/app_routes.dart';
import '../../theme/app_colors.dart';
import '../../auth_layout.dart';
import '../../widgets/button1.dart';
import '../../widgets/input_field.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      children: [
        const AuthTitle('Create a\nnew password'),
        const SizedBox(height: 8),
        const Text(
          "Create a new password that's at least 8 characters long. "
          "You'll use it to log in next time.",
          style: TextStyle(color: AppColors.muted, fontSize: 14),
        ),
        const SizedBox(height: 20),
        const InputField(
          label: 'New password',
          hint: 'Enter new password',
          icon: Icons.lock_outline,
          isPassword: true,
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        const InputField(
          label: 'Confirm new password',
          hint: 'Re-enter new password',
          icon: Icons.verified_user_outlined,
          isPassword: true,
        ),
        const SizedBox(height: 20),
        Button1(
          text: 'Reset password',
          onPressed: () => Get.offAllNamed(AppRoutes.login),
        ),
      ],
    );
  }
}
