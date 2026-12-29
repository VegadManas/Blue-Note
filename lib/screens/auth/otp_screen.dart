import 'dart:async';

import 'package:bluenote/routes/app_routes.dart';
import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/auth_layout.dart';
import 'package:bluenote/widgets/button1.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const _length = 6;

  final _code = TextEditingController();
  Timer? _timer;
  int _seconds = 42;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _seconds = 42;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _seconds--);
      if (_seconds == 0) timer.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _code.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final time = '0:${_seconds.toString().padLeft(2, '0')}';

    return AuthLayout(
      children: [
        const AuthTitle('Verify your code'),
        const SizedBox(height: 20),
        const Text(
          '6-digit OTP code',
          style: TextStyle(
            color: AppColors.black,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        _buildOtpInput(),
        const SizedBox(height: 24),
        Button1(
          text: 'Verify code',
          onPressed: () {
            Get.toNamed(AppRoutes.newpassword);
          },
        ),
        const SizedBox(height: 20),
        Center(
          child: TextButton.icon(
            onPressed: _seconds == 0 ? () => setState(_startTimer) : null,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.link,
              disabledForegroundColor: AppColors.link,
              backgroundColor: AppColors.lilac,
              disabledBackgroundColor: AppColors.lilac,
              padding: const EdgeInsets.symmetric(horizontal: 18),
            ),
            icon: const Icon(Icons.refresh, size: 18),
            label: Text(_seconds == 0 ? 'Resend code' : 'Resend code ($time)'),
          ),
        ),
      ],
    );
  }

  // Six boxes with one hidden TextField on top of them.
  Widget _buildOtpInput() {
    return Stack(
      children: [
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _code,
          builder: (context, value, _) => Row(
            children: [
              for (var i = 0; i < _length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: _buildBox(
                    i < value.text.length ? value.text[i] : null,
                  ),
                ),
              ],
            ],
          ),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0,
            child: TextField(
              controller: _code,
              keyboardType: TextInputType.number,
              autofillHints: const [AutofillHints.oneTimeCode],
              showCursor: false,
              expands: true,
              maxLines: null,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(_length),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBox(String? digit) {
    // Stays 56 for normal text, and grows only for large text.
    final scaledDigit = MediaQuery.textScalerOf(context).scale(24);
    final boxHeight = (scaledDigit * 1.5).clamp(56.0, double.infinity);

    return Container(
      height: boxHeight,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.offWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: digit == null ? AppColors.border : AppColors.button,
        ),
      ),
      // Shrinks the digit only if it is wider than its box.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          digit ?? '•',
          style: TextStyle(
            color: digit == null ? AppColors.hint : AppColors.black,
            fontSize: digit == null ? 16 : 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
