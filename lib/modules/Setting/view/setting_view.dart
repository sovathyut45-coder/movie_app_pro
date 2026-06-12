import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/modules/Theme/controller/theme_controller.dart';

class SettingView extends GetView<ThemeController>{
  const SettingView({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Obx(
        ()=> SwitchListTile(
          title: const Text('Dark Mode'),
          value: controller.isDarkMode.value,
          onChanged: (value){
            controller.toggleTheme();
          },

        )
      ),
    );
  }
}