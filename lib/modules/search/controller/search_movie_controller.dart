import 'package:get/get.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';
import 'package:movie_app_pro/data/repositories/movie_repository.dart';

class SearchMovieController extends GetxController{
  final MovieRepository repository = MovieRepository();
  RxList<MovieModel> movies = <MovieModel>[].obs;
  RxBool isLoading = false.obs;
  final searchText = ''.obs;

  @override
  void onInit() {
    debounce(
      searchText,(value){
        searchMovies(value);
      },
      time: Duration(milliseconds: 500),
    );
    
    super.onInit();
    
  }

  Future<void> searchMovies(String query) async {
    if(query.isEmpty) {
      movies.clear();
      return;
    }
    try{
      isLoading.value = true;
      // 1 option
      //movies.value = await repository.searchMovies(query);
      // 2
      movies.assignAll(
        await repository.searchMovies(query),
      );
    }catch(e){
      print(e);
    }finally{
      isLoading.value = false;
    }
  }
} 