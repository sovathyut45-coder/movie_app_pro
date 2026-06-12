import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../favorite/controller/favorite_controller.dart';
import '../../home/widgets/movie_card.dart';
import '../../../routes/app_routes.dart';

class FavoritesView extends GetView<FavoriteController> {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
      ),
      body: Obx(() {
        if (controller.favoriteMovies.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.favorite_border,
                  size: 80,
                  color: Colors.grey,
                ),
                SizedBox(height: 10),
                Text(
                  'No Favorite Movies',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.favoriteMovies.length,
          itemBuilder: (context, index) {
            final movie = controller.favoriteMovies[index];

            return Dismissible(
              key: Key(movie.id.toString()),
              direction: DismissDirection.endToStart, // Swipe from right to left
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) {
                controller.toggleFavorite(movie);
                Get.snackbar(
                  'Removed',
                  '${movie.title ?? 'Movie'} removed from favorites',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: MovieCard(
                movie: movie,
                onTap: () {
                  Get.toNamed(
                    Routes.MOVIE_DETAIL,
                    arguments: movie.id,
                  );
                },
              ),
            );
          },
        );
      }),
    );
  }
}