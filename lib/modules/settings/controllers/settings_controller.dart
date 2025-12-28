import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:todoapp/data/services/storage_service.dart';

class SettingsController extends GetxController {
  final StorageService _storageService = Get.find();
  final ImagePicker _picker = ImagePicker();

  late final RxString userName;
  late final RxString profileImagePath;

  @override
  void onInit() {
    super.onInit();
    userName = (_storageService.userName ?? '').obs;
    profileImagePath = (_storageService.profileImagePath ?? '').obs;
  }

  void pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      profileImagePath.value = image.path;
    }
  }

  void saveSettings() {
    if (userName.value.isNotEmpty) {
      _storageService.saveUserName(userName.value);
      if (profileImagePath.value.isNotEmpty) {
        _storageService.saveProfileImagePath(profileImagePath.value);
      }
      Get.snackbar(
        'Success',
        'Settings saved!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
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
