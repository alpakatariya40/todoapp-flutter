import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';

class StorageService {
  late Box _box;

  Future<StorageService> init() async {
    final dir = await getApplicationDocumentsDirectory();
    Hive.init(dir.path);
    _box = await Hive.openBox('todoApp');
    return this;
  }

  // Generic method to get a value from the box
  T? get<T>(String key, {T? defaultValue}) => _box.get(key, defaultValue: defaultValue);

  // Generic method to put a value in the box
  Future<void> put(String key, dynamic value) => _box.put(key, value);

  // First Launch
  bool get isFirstLaunch => get('isFirstLaunch', defaultValue: true)!;
  void setFirstLaunch(bool value) => put('isFirstLaunch', value);

  // Theme
  ThemeMode get themeMode {
    final theme = get('theme', defaultValue: 'System');
    switch (theme) {
      case 'Light':
        return ThemeMode.light;
      case 'Dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  void saveThemeMode(ThemeMode themeMode) {
    String theme;
    switch (themeMode) {
      case ThemeMode.light:
        theme = 'Light';
        break;
      case ThemeMode.dark:
        theme = 'Dark';
        break;
      case ThemeMode.system:
        theme = 'System';
        break;
    }
    put('theme', theme);
  }

  // User Name
  String? get userName => get('userName');
  void saveUserName(String name) => put('userName', name);

  // Profile Image
  String? get profileImagePath => get('profileImagePath');
  void saveProfileImagePath(String path) => put('profileImagePath', path);
}
