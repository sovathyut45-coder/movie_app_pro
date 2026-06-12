import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/core/widget/movie_card_shimmer.dart';
import 'package:movie_app_pro/modules/search/controller/search_movie_controller.dart';
import 'package:movie_app_pro/routes/app_routes.dart';

import '../../home/widgets/movie_card.dart';

class SearchView extends GetView<SearchMovieController>{
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              onChanged: (value){
                controller.searchText.value = value;
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Search',
                suffixIcon: Icon(Icons.search),

              ),
            ),
          
          ),
          Expanded(
            child: Obx((){
              if(controller.isLoading.value){
                return ListView.builder(
                  itemCount: 8,
                  itemBuilder: (context, index){
                    return const MovieCardShimmer();
                  },
                );
              }
              return ListView.builder(
                itemCount: controller.movies.length,
                itemBuilder: (context, index){
                  final movie = controller.movies[index];
                  return MovieCard(
                    movie: movie,
                    onTap: (){
                      Get.toNamed(
                        Routes.MOVIE_DETAIL,
                        arguments: movie.id,
                      );
                    },
                  );
                },
              );
            }),
          )
        ],
      ),
    );
  }
}