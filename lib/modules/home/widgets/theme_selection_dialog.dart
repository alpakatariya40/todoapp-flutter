import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todoapp/data/controllers/theme_controller.dart';

class ThemeSelectionDialog extends StatelessWidget {
  const ThemeSelectionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find();

    return AlertDialog(
      title: const Text('Select Theme'),
      content: Obx(() => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RadioListTile<ThemeMode>(
                title: const Text('Light'),
                value: ThemeMode.light,
                groupValue: themeController.themeMode.value,
                onChanged: (value) {
                  if (value != null) {
                    themeController.setTheme(value);
                    Get.back();
                  }
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Dark'),
                value: ThemeMode.dark,
                groupValue: themeController.themeMode.value,
                onChanged: (value) {
                  if (value != null) {
                    themeController.setTheme(value);
                    Get.back();
                  }
                },
              ),
              RadioListTile<ThemeMode>(
                title: const Text('System'),
                value: ThemeMode.system,
                groupValue: themeController.themeMode.value,
                onChanged: (value) {
                  if (value != null) {
                    themeController.setTheme(value);
                    Get.back();
                  }
                },
              ),
            ],
          )),
    );
  }
}
