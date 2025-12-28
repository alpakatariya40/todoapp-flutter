import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todoapp/data/controllers/theme_controller.dart';
import 'package:todoapp/modules/settings/controllers/settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeController = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Personalize',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            Center(
              child: GestureDetector(
                onTap: controller.pickImage,
                child: Obx(() {
                  return CircleAvatar(
                    radius: 60,
                    backgroundColor: theme.colorScheme.primaryContainer,
                    backgroundImage: controller.profileImagePath.value.isNotEmpty
                        ? FileImage(File(controller.profileImagePath.value))
                        : null,
                    child: controller.profileImagePath.value.isEmpty
                        ? Icon(
                            Icons.person,
                            size: 60,
                            color: theme.colorScheme.onPrimaryContainer,
                          )
                        : null,
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: controller.pickImage,
                child: const Text('Change profile picture'),
              ),
            ),
            const SizedBox(height: 32),
            Obx(() {
              return TextFormField(
                initialValue: controller.userName.value,
                onChanged: (value) => controller.userName.value = value,
                decoration: const InputDecoration(
                  labelText: 'Your Name',
                  border: OutlineInputBorder(),
                ),
              );
            }),
            const SizedBox(height: 32),
            Text(
              'Theme',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Obx(() {
              return ListTile(
                title: const Text('Theme Mode'),
                trailing: DropdownButton<ThemeMode>(
                  value: themeController.themeMode.value,
                  items: const [
                    DropdownMenuItem(
                      value: ThemeMode.system,
                      child: Text('System'),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.light,
                      child: Text('Light'),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.dark,
                      child: Text('Dark'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      themeController.setTheme(value);
                    }
                  },
                ),
              );
            }),
            const SizedBox(height: 48),
            Center(
              child: ElevatedButton(
                onPressed: controller.saveSettings,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                ),
                child: const Text('Save Settings'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
