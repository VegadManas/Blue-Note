import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/blue_note.dart';
import 'package:bluenote/widgets/button1.dart';
import 'package:bluenote/widgets/input_field.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
        systemNavigationBarContrastEnforced: false,
      ),
      child: Scaffold(
        // Keeps the layout from shrinking when the keyboard opens.
        resizeToAvoidBottomInset: false,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.white, AppColors.offWhite],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: SizedBox(
                  width: constraints.maxWidth,
                  height: constraints.maxHeight,
                  // Shrinks the whole page only if it is too tall.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.topCenter,
                    child: SizedBox(
                      width: constraints.maxWidth.clamp(0.0, 440.0),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 16,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const BlueNoteLogo(imageSize: 64, fontSize: 26),
                                const SizedBox(height: 24),
                                const Text(
                                  'Create your account',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Set up your profile to publish notes and '
                                  'follow creators.',
                                  style: TextStyle(
                                    color: AppColors.muted,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                _buildForm(),
                                const SizedBox(height: 16),
                                _buildLogin(),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 24,
                            left: 12,
                            child: IconButton(
                              tooltip: 'Back',
                              color: AppColors.black,
                              icon: const Icon(Icons.arrow_back),
                              onPressed: () => Get.back(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.6)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const InputField(
            label: 'Username',
            hint: 'Choose a username',
            icon: Icons.person_outline,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          const InputField(
            label: 'Email or phone number',
            hint: 'Registered email or phone number',
            icon: Icons.contact_mail_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          const InputField(
            label: 'Password',
            hint: 'Create a password',
            icon: Icons.lock_outline,
            isPassword: true,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          const InputField(
            label: 'Confirm password',
            hint: 'Re-enter your password',
            icon: Icons.verified_user_outlined,
            isPassword: true,
            textInputAction: TextInputAction.done,
          ),
          const SizedBox(height: 20),
          Button1(text: 'Create account', onPressed: () {}),
        ],
      ),
    );
  }

  Widget _buildLogin() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.lilac,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.6)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Text(
            'Already have an account?',
            style: TextStyle(color: AppColors.muted),
          ),
          TextButton.icon(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(foregroundColor: AppColors.link),
            iconAlignment: IconAlignment.end,
            icon: const Icon(Icons.arrow_forward, size: 18),
            label: const Text('Log in'),
          ),
        ],
      ),
    );
  }
}
