import 'package:get/get.dart';
import 'package:movie_app_pro/modules/Setting/view/setting_view.dart';
import 'package:movie_app_pro/modules/favorite/view/favorite_view.dart';
import 'package:movie_app_pro/modules/home/bindings/home_binding.dart';
import 'package:movie_app_pro/modules/home/view/home_view.dart';
import 'package:movie_app_pro/modules/movie_detail/binding/movie_detail_binding.dart';
import 'package:movie_app_pro/modules/movie_detail/view/movie_detail_view.dart';
import 'package:movie_app_pro/modules/search/binding/search_binding.dart';
import 'package:movie_app_pro/modules/search/view/search_view.dart';
import 'package:movie_app_pro/modules/watchList/view/watchlist_view.dart';
import 'package:movie_app_pro/routes/app_routes.dart';
class AppPages {
  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      
    ),
    GetPage(
      name: Routes.MOVIE_DETAIL,
      page: () =>  MovieDetailView(),
      binding: MovieDetailBinding(),
    ),
    GetPage(
      name: Routes.SEARCH,
      page: () => const SearchView(),
      binding: SearchBinding(),
    ),
    GetPage(
      name: Routes.FAVORITES,
      page: () => const FavoritesView(),
    ),
    GetPage(
      name: Routes.WATCHLIST,
      page: ()=> const WatchlistView()
    ),

    GetPage(
      name: Routes.SETTING,
      page: () => SettingView()
    )

  ];
}