import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todoapp/data/models/todo.dart';
import 'package:todoapp/data/controllers/theme_controller.dart';
import 'package:todoapp/data/services/notification_service.dart';
import 'package:todoapp/data/services/storage_service.dart';
import 'package:todoapp/modules/dashboard/bindings/dashboard_binding.dart';
import 'package:todoapp/modules/dashboard/views/dashboard_view.dart';
import 'package:todoapp/modules/onboarding/bindings/onboarding_binding.dart';
import 'package:todoapp/modules/onboarding/views/onboarding_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  Hive.registerAdapter(TodoAdapter());
  await Hive.openBox<Todo>('todos');

  // Initialize services correctly
  await Get.putAsync<StorageService>(() async {
    final service = StorageService();
    await service.init();
    return service;
  });

  await Get.putAsync<NotificationService>(() async {
    final service = NotificationService();
    await service.init();
    return service;
  });

  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final storageService = Get.find<StorageService>();

    const Color primarySeedColor = Colors.deepPurple;

    // Using default text theme
    final TextTheme appTextTheme = ThemeData().textTheme;

    final ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.light,
      ),
      textTheme: appTextTheme.copyWith(
          displayLarge:
              const TextStyle(fontSize: 57, fontWeight: FontWeight.bold),
          titleLarge: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
          bodyMedium: const TextStyle(fontSize: 14),
          headlineMedium:
              const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      appBarTheme: AppBarTheme(
        backgroundColor: primarySeedColor,
        foregroundColor: Colors.white,
        titleTextStyle:
            const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: primarySeedColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );

    final ThemeData darkTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.dark,
        background: Colors.grey[900],
        onBackground: Colors.white,
        surface: Colors.grey[850],
        onSurface: Colors.white,
      ),
      textTheme: appTextTheme.copyWith(
        displayLarge: const TextStyle(
            fontSize: 57, fontWeight: FontWeight.bold, color: Colors.white),
        titleLarge: const TextStyle(
            fontSize: 22, fontWeight: FontWeight.w500, color: Colors.white),
        bodyMedium:
            const TextStyle(fontSize: 14, color: Colors.white70),
        headlineMedium: const TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.grey[900],
        foregroundColor: Colors.white,
        titleTextStyle:
            const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          backgroundColor: Colors.deepPurple[200],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );

    return Obx(() => GetMaterialApp(
          title: 'Flutter Todo App',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: themeController.themeMode.value,
          initialRoute:
              storageService.isFirstLaunch ? '/onboarding' : '/dashboard',
          getPages: [
            GetPage(
              name: '/onboarding',
              page: () => const OnboardingView(),
              binding: OnboardingBinding(),
            ),
            GetPage(
              name: '/dashboard',
              page: () => const DashboardView(),
              binding: DashboardBinding(),
            ),
          ],
        ));
  }
}
