import 'package:get/get.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';
import 'package:movie_app_pro/data/repositories/watch_list_repository.dart';

class WatchListController extends GetxController{
  final WatchListRepository repository = WatchListRepository();
  RxList<MovieModel> watchlist = <MovieModel>[].obs; // <MovieModel>

  @override
  void onInit() {
    watchlist.assignAll(repository.getWatchList());
    super.onInit();
  }

  void toggleWatchList(MovieModel movie) {
    final index = watchlist.indexWhere((e) => e.id == movie.id);
    if(index != -1){
      watchlist.removeAt(index);
    }else{
      watchlist.add(movie);
    }
    repository.saveWatchList(watchlist);
  }

  bool isWatchList(int movieId) {
    return watchlist.any((e) => e.id == movieId);
  }

}