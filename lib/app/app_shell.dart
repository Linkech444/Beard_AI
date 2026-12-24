import 'package:beard_ai/app/app_theme.dart';
import 'package:beard_ai/screens/beard_styles_screen.dart';
import 'package:beard_ai/screens/home_screen.dart';
import 'package:beard_ai/screens/profile_screen.dart';
import 'package:beard_ai/screens/shaving_guide_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Hosts the four top-level destinations and the bottom navigation bar.
///
/// All four screens are kept alive in an [IndexedStack], so each destination
/// keeps its state (for example its scroll position) while another one is
/// selected. Only the selected screen is painted and receives input.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  /// Key of the [IndexedStack] that holds the four destinations.
  static const Key stackKey = ValueKey<String>('app_shell_stack');

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const int _homeIndex = 0;
  static const int _beardStylesIndex = 1;
  static const int _shavingGuideIndex = 2;

  int _selectedIndex = _homeIndex;

  void _select(int index) {
    if (index == _selectedIndex) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final screens = <Widget>[
      HomeScreen(
        onOpenBeardStyles: () => _select(_beardStylesIndex),
        onOpenShavingGuide: () => _select(_shavingGuideIndex),
      ),
      const BeardStylesScreen(),
      const ShavingGuideScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        key: AppShell.stackKey,
        index: _selectedIndex,
        sizing: StackFit.expand,
        children: screens,
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.surface)),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _select,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.face_outlined),
              selectedIcon: Icon(Icons.face),
              label: 'Beard Styles',
            ),
            NavigationDestination(
              icon: Icon(Icons.content_cut_outlined),
              selectedIcon: Icon(Icons.content_cut),
              label: 'Shaving Guide',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
