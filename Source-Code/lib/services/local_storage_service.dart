import 'package:shared_preferences/shared_preferences.dart';

import '../core/app_constants.dart';
import '../models/bridge_item.dart';

class LocalStorageService {
  const LocalStorageService();

  Future<String?> loadThemeModeName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.storageKeyThemeMode);
  }

  Future<void> saveThemeModeName(String modeName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.storageKeyThemeMode, modeName);
  }

  Future<List<BridgeItem>> loadSavedItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(AppConstants.storageKeySavedItems);
    return BridgeItem.decodeList(raw);
  }

  Future<void> saveSavedItems(List<BridgeItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      AppConstants.storageKeySavedItems,
      BridgeItem.encodeList(items),
    );
  }
}
