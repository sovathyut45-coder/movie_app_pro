import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:movie_app_pro/InitialBinding/initial_binding.dart';
import 'package:movie_app_pro/core/Theme/app_theme.dart';
import 'package:movie_app_pro/routes/app_pages.dart';
import 'package:movie_app_pro/routes/app_routes.dart';
import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(
    // Wrap your app with DevicePreview
    DevicePreview(
      enabled: !kReleaseMode, // បើកតែពេលកំពុងសរសេរកូដ បិទពេលបង្កើតកម្មវិធីពិត
      builder: (context) => const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Movie App Pro',
      // theme: ThemeData(primarySwatch: Colors.blue),
      initialBinding: InitialBinding(),
      themeMode: ThemeMode.system,
      darkTheme: AppTheme.darkTheme,
      theme: AppTheme.lightTheme,
      initialRoute: Routes.HOME,
      getPages: AppPages.routes,
      
    );
  }
}


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:movie_app_pro/routes/app_pages.dart';
// import 'package:movie_app_pro/routes/app_routes.dart';

// void main() {
//   runApp(const MainApp());
// }

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Movie App Pro',
//       theme: ThemeData(primarySwatch: Colors.blue),
//       initialRoute: Routes.HOME,
//       getPages: AppPages.routes,
//     );
//   }
// }