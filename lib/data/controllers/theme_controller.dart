import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todoapp/data/services/storage_service.dart';

class ThemeController extends GetxController {
  final StorageService _storageService = Get.find();
  late final Rx<ThemeMode> themeMode;

  @override
  void onInit() {
    super.onInit();
    themeMode = _storageService.themeMode.obs;
  }

  void setTheme(ThemeMode newThemeMode) {
    themeMode.value = newThemeMode;
    _storageService.saveThemeMode(newThemeMode);
  }
}
