import 'dart:convert';
import 'package:get/get.dart';
import 'package:movie_app_pro/data/datasource/movie_datasource.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';

class MovieRepository {
  final MovieDatasource datasource = MovieDatasource();

Future<List<MovieModel>> getTrendingMovies(int page) async {
  try{
    final response = await datasource.getTrendingMovies(page);
    final List results = response.data['results'];

    return results.map((e) => MovieModel.fromJson(e)).toList();
  }catch(e){
    print(e);
    return [];
  }
}

  Future<MovieModel> getMovieDetails(int movieId) async {
    final response = await datasource.getMovieDetails(movieId);

    return MovieModel.fromJson(response.data);
  }

  Future<List<MovieModel>> searchMovies(String query)async{
    final response = await datasource.searchMovies(query);
    final List results = response.data['results'];

    return results.map((e) => MovieModel.fromJson(e)).toList();
  }

  Future<String?> getTrailerKey(int movieId) async{
    final response = await datasource.getMovieVideo(movieId);
    final List results = response.data['results'];
    if(results.isEmpty){
      return null;
    }
    final trailer = results.firstWhere(
      (e)=> e['site'] == 'YouTube' && e['type'] == 'Trailer',
      orElse: () => null,
    );
    if(trailer == null){
      return null;
    }
    return trailer['key'];
    
  }
}