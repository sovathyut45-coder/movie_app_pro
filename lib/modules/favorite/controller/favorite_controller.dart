import 'package:get/get.dart';
import 'package:movie_app_pro/data/service,datasouce/favorite_service.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';

class FavoriteController extends GetxController {
  final FavoriteService service = FavoriteService();

  RxList<MovieModel> favoriteMovies =
    <MovieModel>[].obs;

  @override
  void onInit() {
    favoriteMovies.assignAll(
      service.getFavorites()
    );
    super.onInit();
  }

  void toggleFavorite(MovieModel movie) {
    final index = favoriteMovies.indexWhere((e) => e.id == movie.id);
    if(index != -1){
      favoriteMovies.removeAt(index);

    }else{
      favoriteMovies.add(movie);
    }
    service.saveFavorites(favoriteMovies);
  }

  bool isFavorite(int movieId) {
    return favoriteMovies.any((e) => e.id == movieId);
  }
}