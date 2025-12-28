import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todoapp/data/services/storage_service.dart';
import 'package:todoapp/modules/dashboard/views/dashboard_view.dart';

class OnboardingController extends GetxController {
  final StorageService _storageService = Get.find();
  final ImagePicker _picker = ImagePicker();

  final RxString userName = ''.obs;
  final RxString profileImagePath = ''.obs;

  void pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      profileImagePath.value = image.path;
    }
  }

  void saveOnboardingData() {
    if (userName.value.isNotEmpty) {
      _storageService.saveUserName(userName.value);
      if (profileImagePath.value.isNotEmpty) {
        _storageService.saveProfileImagePath(profileImagePath.value);
      }
      _storageService.setFirstLaunch(false);
      Get.offAll(() => const DashboardView());
    } else {
      Get.snackbar(
        'Error',
        'Please enter your name',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
