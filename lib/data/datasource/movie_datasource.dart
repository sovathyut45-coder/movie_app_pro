import 'package:dio/dio.dart';
// បន្ថែមពាក្យ 'GetConnect' នៅខាងមុខ ដើម្បីសម្គាល់បណ្ណាល័យ GetX
import 'package:get/get_connect/http/src/response/response.dart' as GetConnect;
import 'package:movie_app_pro/core/network/dio_client.dart';

class MovieDatasource {
  // នេះប្រើ Response ពី Dio - គ្មានបញ្ហាទៀតទេ
  Future<Response<dynamic>> getTrendingMovies(int page) async {
    return await DioClient.dio.get(
      '/trending/movie/week',
      queryParameters: {
        'page': page,
      }
    );
  }

  Future<Response<dynamic>> getMovieDetails(int movieId) async {
    return await DioClient.dio.get(
      '/movie/$movieId',
    );
  }

  Future<Response<dynamic>> searchMovies(String query) async {
    return await DioClient.dio.get(
      '/search/movie',
      queryParameters: {
        'query': query,
      },
    );
  }

  Future<Response<dynamic>> getMovieVideo(int movieId) async {
    return await DioClient.dio.get(
      '/movie/$movieId/videos',
    );
  }

}