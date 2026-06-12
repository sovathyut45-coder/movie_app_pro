import 'package:get_storage/get_storage.dart';
import '../models/movie_model.dart';

class FavoriteService {
  final GetStorage box = GetStorage();

  static const String key =
      'favorite_movies';

  List<MovieModel> getFavorites() {

    final data =
        box.read(key);

    if (data == null) {
      return [];
    }

    return List<Map<String, dynamic>>
        .from(data)
        .map(
          (e) => MovieModel.fromJson(e),
        )
        .toList();
  }

  void saveFavorites(
    List<MovieModel> movies,
  ) {
    box.write(
      key,
      movies
          .map(
            (e) => e.toJson(),
          )
          .toList(),
    );
  }
}