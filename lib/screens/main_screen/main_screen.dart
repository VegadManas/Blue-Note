import 'package:bluenote/screens/home_screen/home_screen.dart';
import 'package:bluenote/screens/home_screen/widgets/app_drawer.dart';
import 'package:bluenote/screens/message_screen.dart/message_screen.dart';
import 'package:bluenote/screens/profile_screen_me/profile_screen.dart';
import 'package:bluenote/screens/trends_screen/trends_screen.dart';
import 'package:bluenote/widgets/app_bottom_navigation.dart';
import 'package:material_ui/material_ui.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final _pages = const [
    HomeScreen(),
    TrendsScreen(),
    MessageScreen(),
    ProfileScreen(),
  ];

  void _selectPage(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      drawer: const AppDrawer(),
      body: Row(
        children: [
          if (isDesktop)
            AppBottomNavigation(
              vertical: true,
              currentIndex: _currentIndex,
              onTap: _selectPage,
            ),
          Expanded(
            key: const ValueKey('pages'),
            child: IndexedStack(index: _currentIndex, children: _pages),
          ),
        ],
      ),
      bottomNavigationBar: isDesktop
          ? null
          : AppBottomNavigation(
              currentIndex: _currentIndex,
              onTap: _selectPage,
            ),
    );
  }
}
