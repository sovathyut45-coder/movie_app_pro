import 'package:movie_app_pro/data/models/movie_model.dart';
import 'package:movie_app_pro/data/service,datasouce/watch_list_datasource.dart';

class WatchListRepository {
  final WatchListDatasource datasource = WatchListDatasource();

  List<MovieModel> getWatchList() {
    return datasource.getWatchList();
  }

  void saveWatchList(List<MovieModel> movies) {
    return datasource.saveWatchList(movies);
  }
}