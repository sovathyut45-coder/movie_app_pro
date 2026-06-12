import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/data/repositories/theme_repository.dart';

class ThemeController extends GetxController {
  RxBool isDarkMode = false.obs;
  final ThemeRepository repository = ThemeRepository();

  @override
  void onInit() {
    isDarkMode.value = repository.getTheme();
    // load theme
    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
    super.onInit();
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;

    repository.saveTheme(
      isDarkMode.value,
    );

    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
  }
  
}