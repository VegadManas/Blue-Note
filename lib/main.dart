import 'package:bluenote/routes/app_page.dart';
import 'package:bluenote/routes/app_routes.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' as mui;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const BlueNote());
}

class BlueNote extends StatelessWidget {
  const BlueNote({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [mui.DefaultMaterialLocalizations.delegate],
      initialRoute: AppRoutes.splash,
      getPages: AppPages.pages,
      builder: (context, child) =>
          MediaQuery.withClampedTextScaling(maxScaleFactor: 1, child: child!),
    );
  }
}
