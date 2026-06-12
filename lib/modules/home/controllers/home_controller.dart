import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';
import 'package:movie_app_pro/data/repositories/movie_repository.dart';

class HomeController extends GetxController {
  var title = 'The Movie App'.obs;

  final MovieRepository repository = MovieRepository();
  RxList<MovieModel> movies = <MovieModel>[].obs;
  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxString errorMessage = ''.obs;
  int currentPage = 1;
  bool hasMore = true;
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    getTrendingMovies();
    scrollController.addListener(
      (){
        if(scrollController.position.pixels >= scrollController.position.maxScrollExtent -300){
          loadMoreMovies();
        }
      }
    );
    super.onInit();
  }

  @override
  void onClose() {

    scrollController.dispose();

    super.onClose();
  }
Future<void> getTrendingMovies() async {
    try {
      isLoading.value = true;
      currentPage = 1;
      movies.value =
          await repository
              .getTrendingMovies(currentPage);
    }catch (e) {
      errorMessage.value = e.toString();
    }
    finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreMovies() async {

    if (isLoadingMore.value) {
      return;
    }

    if (!hasMore) {
      return;
    }

    try {

      isLoadingMore.value = true;

      currentPage++;

      final newMovies =
          await repository
              .getTrendingMovies(
        currentPage,
      );

      if (newMovies.isEmpty) {
        hasMore = false;
        return;
      }

      movies.addAll(newMovies);

    } catch (e) {

      currentPage--;

    } finally {

      isLoadingMore.value = false;

    }
  }

}
