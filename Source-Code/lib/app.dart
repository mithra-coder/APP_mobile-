import 'package:material_ui/material_ui.dart';

import 'core/app_constants.dart';
import 'data/heritage_catalog.dart';
import 'models/artisan_profile.dart';
import 'models/bridge_item.dart';
import 'models/learner_profile.dart';
import 'models/user_profile.dart';
import 'routes/app_routes.dart';
import 'screens/about_screen.dart';
import 'screens/artisan_dashboard_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/learner_dashboard_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/splash_screen.dart';
import 'services/local_storage_service.dart';
import 'theme/app_theme.dart';

class MarabuBridgeApp extends StatefulWidget {
  const MarabuBridgeApp({
    super.key,
    this.storageService = const LocalStorageService(),
    this.showSplash = true,
  });

  final LocalStorageService storageService;
  final bool showSplash;

  @override
  State<MarabuBridgeApp> createState() => _MarabuBridgeAppState();
}

class _MarabuBridgeAppState extends State<MarabuBridgeApp> {
  final GlobalKey<ScaffoldMessengerState> _messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  ThemeMode _themeMode = ThemeMode.system;
  int _selectedIndex = AppTab.home.index;
  String _selectedCategory = 'All';
  List<BridgeItem> _savedItems = const [];
  UserProfile? _userProfile;
  ArtisanProfile? _artisanProfile;
  LearnerProfile? _learnerProfile;
  bool _isLoggedIn = false;
  late bool _showSplash;

  @override
  void initState() {
    super.initState();
    _showSplash = widget.showSplash;
    _loadInitialState();
  }

  Future<void> _loadInitialState() async {
    final savedTheme = await widget.storageService.loadThemeModeName();
    final savedItems = await widget.storageService.loadSavedItems();
    final userProfile = await widget.storageService.loadUserProfile();
    final artisanProfile = await widget.storageService.loadArtisanProfile();
    final learnerProfile = await widget.storageService.loadLearnerProfile();
    final isLoggedIn = await widget.storageService.loadIsLoggedIn();
    if (!mounted) {
      return;
    }
    final mode = savedTheme == null ? null : _parseThemeMode(savedTheme);
    setState(() {
      if (mode != null) {
        _themeMode = mode;
      }
      _savedItems = savedItems;
      _userProfile = userProfile;
      _artisanProfile = artisanProfile;
      _learnerProfile = learnerProfile;
      _isLoggedIn = isLoggedIn;
    });
  }

  Future<void> _handleLearnerProfileSaved(LearnerProfile profile) async {
    setState(() => _learnerProfile = profile);
    await widget.storageService.saveLearnerProfile(profile);
    _messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Saved learner profile for ${profile.fullName}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleArtisanProfileSaved(ArtisanProfile profile) async {
    setState(() => _artisanProfile = profile);
    await widget.storageService.saveArtisanProfile(profile);
    _messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Saved artisan profile: ${profile.traditionalSkill}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleRegistered(UserProfile profile) async {
    setState(() {
      _userProfile = profile;
      _isLoggedIn = true;
    });
    await widget.storageService.saveUserProfile(profile);
    await widget.storageService.saveIsLoggedIn(true);
    _messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Welcome, ${profile.name} (${profile.role.label})!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleLoggedIn(String email) async {
    setState(() => _isLoggedIn = true);
    await widget.storageService.saveIsLoggedIn(true);
    _messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text('Signed in as $email'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleLogout() async {
    setState(() => _isLoggedIn = false);
    await widget.storageService.saveIsLoggedIn(false);
    _messengerKey.currentState?.showSnackBar(
      const SnackBar(
        content: Text('You have been logged out'),
        duration: Duration(seconds: 2),
      ),
    );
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

  Future<void> _toggleSave(BridgeItem item) async {
    final exists = _savedItems.any((saved) => saved.id == item.id);
    final updated = exists
        ? _savedItems.where((saved) => saved.id != item.id).toList()
        : [item, ..._savedItems];

    setState(() => _savedItems = updated);
    await widget.storageService.saveSavedItems(updated);

    _messengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(
          exists
              ? 'Removed "${item.title}" from Saved'
              : 'Saved "${item.title}" for offline reading',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _selectTab(AppTab tab) {
    setState(() => _selectedIndex = tab.index);
  }

  void _openCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _selectedIndex = AppTab.explore.index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final savedIds = _savedItems.map((item) => item.id).toSet();
    final featuredItem = HeritageCatalog.items.first;

    final Widget homeDestination;
    if (_isLoggedIn && _userProfile != null) {
      if (_userProfile!.role == UserRole.artisan) {
        homeDestination = ArtisanDashboardScreen(
          profile: _userProfile!,
          artisanProfile: _artisanProfile,
          savedCount: _savedItems.length,
          onExplore: () => _openCategory('All'),
          onOpenSaved: () => _selectTab(AppTab.saved),
          onOpenAccount: () => _selectTab(AppTab.about),
          onArtisanProfileSaved: _handleArtisanProfileSaved,
          onLogout: _handleLogout,
        );
      } else {
        homeDestination = LearnerDashboardScreen(
          profile: _userProfile!,
          learnerProfile: _learnerProfile,
          savedCount: _savedItems.length,
          featuredItem: featuredItem,
          isFeaturedSaved: savedIds.contains(featuredItem.id),
          onExplore: () => _openCategory('All'),
          onSelectCategory: _openCategory,
          onOpenSaved: () => _selectTab(AppTab.saved),
          onOpenAccount: () => _selectTab(AppTab.about),
          onToggleSave: _toggleSave,
          onLearnerProfileSaved: _handleLearnerProfileSaved,
          onLogout: _handleLogout,
        );
      }
    } else {
      homeDestination = HomeScreen(
        savedCount: _savedItems.length,
        featuredItem: featuredItem,
        isFeaturedSaved: savedIds.contains(featuredItem.id),
        onExplore: () => _openCategory('All'),
        onSelectCategory: _openCategory,
        onOpenSaved: () => _selectTab(AppTab.saved),
        onToggleSave: _toggleSave,
      );
    }

    final destinations = <Widget>[
      homeDestination,
      ExploreScreen(
        selectedCategory: _selectedCategory,
        savedIds: savedIds,
        onCategoryChanged: (category) =>
            setState(() => _selectedCategory = category),
        onToggleSave: _toggleSave,
      ),
      SavedScreen(
        savedItems: _savedItems,
        onToggleSave: _toggleSave,
        onExplore: () => _openCategory('All'),
      ),
      AboutScreen(
        themeMode: _themeMode,
        onThemeModeChanged: _updateThemeMode,
        userProfile: _userProfile,
        isLoggedIn: _isLoggedIn,
        onLoggedIn: _handleLoggedIn,
        onRegistered: _handleRegistered,
        onLogout: _handleLogout,
      ),
    ];

    return MaterialApp(
      title: AppConstants.appName,
      scaffoldMessengerKey: _messengerKey,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showSplash
          ? SplashScreen(
              onFinished: () => setState(() => _showSplash = false),
            )
          : Scaffold(
              body: IndexedStack(
                index: _selectedIndex,
                children: destinations,
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: (index) =>
                    setState(() => _selectedIndex = index),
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
