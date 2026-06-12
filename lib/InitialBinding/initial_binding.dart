import 'package:get/get.dart';
import 'package:movie_app_pro/modules/Theme/controller/theme_controller.dart';
import 'package:movie_app_pro/modules/favorite/controller/favorite_controller.dart';
import 'package:movie_app_pro/modules/watchList/controller/watch_list_controller.dart';

class InitialBinding extends Bindings{
  @override
  void dependencies() {
    Get.put(
      FavoriteController(),
      permanent: true
    );

    Get.put(
      WatchListController(),
      permanent: true
    );

    Get.put(
      ThemeController(),
      permanent: true
    );
  }
}