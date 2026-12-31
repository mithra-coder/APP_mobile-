import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'routes/app_routes.dart';
import 'screens/about_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/saved_screen.dart';
import 'services/local_storage_service.dart';
import 'theme/app_theme.dart';

class MarabuBridgeApp extends StatefulWidget {
  const MarabuBridgeApp({
    super.key,
    this.storageService = const LocalStorageService(),
  });

  final LocalStorageService storageService;

  @override
  State<MarabuBridgeApp> createState() => _MarabuBridgeAppState();
}

class _MarabuBridgeAppState extends State<MarabuBridgeApp> {
  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = AppTab.home.index;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final saved = await widget.storageService.loadThemeModeName();
    if (!mounted || saved == null) {
      return;
    }
    final mode = _parseThemeMode(saved);
    if (mode != null && mode != _themeMode) {
      setState(() => _themeMode = mode);
    }
  }

  ThemeMode? _parseThemeMode(String name) {
    for (final value in ThemeMode.values) {
      if (value.name == name) {
        return value;
      }
    }
    return null;
  }

  Future<void> _updateThemeMode(ThemeMode mode) async {
    setState(() => _themeMode = mode);
    await widget.storageService.saveThemeModeName(mode.name);
  }

  void _selectTab(AppTab tab) {
    setState(() => _selectedIndex = tab.index);
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(
        onExplore: () => _selectTab(AppTab.explore),
        onOpenSaved: () => _selectTab(AppTab.saved),
      ),
      const ExploreScreen(),
      const SavedScreen(),
      AboutScreen(
        themeMode: _themeMode,
        onThemeModeChanged: _updateThemeMode,
      ),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(
          index: _selectedIndex,
          children: destinations,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.explore_outlined),
              selectedIcon: Icon(Icons.explore),
              label: 'Explore',
            ),
            NavigationDestination(
              icon: Icon(Icons.bookmark_outline),
              selectedIcon: Icon(Icons.bookmark),
              label: 'Saved',
            ),
            NavigationDestination(
              icon: Icon(Icons.info_outline),
              selectedIcon: Icon(Icons.info),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}
