import 'package:bluenote/routes/app_routes.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';

import 'package:get/get.dart';

import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _timer = Timer(const Duration(seconds: 2), () {
      if (mounted) {
        Get.offNamed(AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment(-0.8, -0.94),
            end: Alignment(0.8, 0.94),
            colors: [AppColors.primary, AppColors.gmerger, AppColors.primary2],
            stops: [0.25, 0.5, 0.75],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Logo placeholder
              Container(
                width: 90,
                height: 110,
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/logo-1.png',
                  width: 150,
                  height: 150,
                  fit: BoxFit.contain,
                  filterQuality: FilterQuality.high,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'BlueNote',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Spacer(),

              const Padding(
                padding: EdgeInsets.only(left: 16, right: 16, bottom: 35),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'DISCOVER • CREATE • CONNECT',
                    maxLines: 1,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
