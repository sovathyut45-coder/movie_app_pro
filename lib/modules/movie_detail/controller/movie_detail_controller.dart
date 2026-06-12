import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';
import 'package:movie_app_pro/data/repositories/movie_repository.dart';
import 'package:url_launcher/url_launcher.dart';

class MovieDetailController extends GetxController{
  final MovieRepository repository = MovieRepository();

  Rxn<MovieModel> movie = Rxn<MovieModel>();
  RxBool isLoading = false.obs;
  RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final movieId = Get.arguments as int;
    getMovieDetails(movieId);

  }

   @override
  void onClose() {
    // ✅ សម្អាតទិន្នន័យពេលចេញពីទំព័រ
    movie.value = null;
    isLoading.value = false;
    super.onClose();
  }

  Future<void> getMovieDetails(int movieId) async{
    try{
      isLoading.value = true;
      movie.value = await repository.getMovieDetails(movieId);
    }catch(e){
      errorMessage.value = e.toString();
    }finally{
      isLoading.value = false;
    }
  }

  Future<void> watchTrailer(int movieId) async {
    final trailerKey = await repository.getTrailerKey(movieId);
    if(trailerKey == null){
      Get.snackbar('Oops', 'No trailer found');
      return;
    }

    final url = 'https://www.youtube.com/watch?v=$trailerKey';
    await launchUrl(Uri.parse(url));

  }
}