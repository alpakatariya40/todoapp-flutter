import 'package:get/get.dart';
import 'package:todoapp/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:todoapp/modules/home/controllers/home_controller.dart';
import 'package:todoapp/modules/settings/controllers/settings_controller.dart';

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<SettingsController>(() => SettingsController());
  }
}
