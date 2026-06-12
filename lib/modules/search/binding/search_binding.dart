import 'package:get/get.dart';
import 'package:movie_app_pro/modules/search/controller/search_movie_controller.dart';

class SearchBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<SearchMovieController>(
      () => SearchMovieController());
  }
}