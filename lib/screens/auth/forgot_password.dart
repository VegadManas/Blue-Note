import 'package:bluenote/auth_layout.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../../widgets/button1.dart';
import '../../widgets/input_field.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      children: [
        const AuthTitle('Reset your password'),
        const SizedBox(height: 20),
        const InputField(
          label: 'Email or phone number',
          hint: 'Email or phone number',
          icon: Icons.mail_outline,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 24),
        Button1(
          text: 'Send OTP',
          onPressed: () {
            Get.toNamed(AppRoutes.otpscreen);
          },
        ),
      ],
    );
  }
}
