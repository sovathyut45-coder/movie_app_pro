// import 'package:get_storage/get_storage.dart';
// import 'package:movie_app_pro/data/models/movie_model.dart';

// class WatchListDatasource {
//   final GetStorage box = GetStorage();
//   static const String key = 'watchlist_movies';

//   List<MovieModel>getWatchList(){
//     final data = box.read(key);
//     if(data == null){
//       return [];
//     }
//     return List<Map<String,dynamic>>.from(data).map((e) => MovieModel.fromJson(e)).toList();
//   }
//   void saveWatchList(List<MovieModel> movies){
//     box.write(key, movies.map((e) => e.toJson()).toList());
//   }
// }

// ===========================verson 2===============================

import 'package:movie_app_pro/data/LocalStorageDatasource/local_storage_datasource.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';

class WatchListDatasource {
  final LocalStorageDatasource
      localStorage =
          LocalStorageDatasource();

  static const String key =
      'watchlist_movies';

  List<MovieModel> getWatchList() {
    final data =
        localStorage.read(key);

    if (data == null) {
      return [];
    }

    return List<Map<String, dynamic>>
        .from(data)
        .map(
          (e) =>
              MovieModel.fromJson(e),
        )
        .toList();
  }

  void saveWatchList(
    List<MovieModel> movies,
  ) {
    localStorage.write(
      key,
      movies
          .map(
            (e) => e.toJson(),
          )
          .toList(),
    );
  }
}