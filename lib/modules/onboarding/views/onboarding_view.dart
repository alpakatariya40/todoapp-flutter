import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:todoapp/modules/onboarding/controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to TodoApp',
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Let\'s get you set up',
                  style: theme.textTheme.bodyLarge,
                ),
                const SizedBox(height: 48),
                GestureDetector(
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
                const SizedBox(height: 16),
                TextButton(
                  onPressed: controller.pickImage,
                  child: const Text('Choose a profile picture'),
                ),
                const SizedBox(height: 32),
                TextField(
                  onChanged: (value) => controller.userName.value = value,
                  decoration: const InputDecoration(
                    labelText: 'Your Name',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: controller.saveOnboardingData,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
