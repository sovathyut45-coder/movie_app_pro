import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/modules/home/widgets/movie_card.dart';
import 'package:movie_app_pro/modules/watchList/controller/watch_list_controller.dart';
import 'package:movie_app_pro/routes/app_routes.dart';

class WatchlistView extends GetView<WatchListController>{
  const WatchlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Watchlist"),
      ),

      body: Obx(
        (){
          if(controller.watchlist.isEmpty){
            return const Center(child: Text("No Watchlist"),);
          }

          return ListView.builder(
            itemCount: controller.watchlist.length,
            itemBuilder: (context, index) {
              final movie = controller.watchlist[index];
              return Dismissible(
                key: Key(movie.id.toString()),
                direction: DismissDirection.endToStart,
                background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
                onDismissed: (direction){
                  controller.toggleWatchList(movie);
                  Get.snackbar(
                    "Removed",
                    "${movie.title} removed from watchlist",
                    backgroundColor: Colors.green,
                    colorText: Colors.white,
                    snackPosition: SnackPosition.BOTTOM
                  );
                },
                child: MovieCard(
                  movie: movie,
                  onTap: () {
                    Get.toNamed(Routes.MOVIE_DETAIL, arguments: movie.id);
                  },
                ),
              );
            },
          );
          
            
        }
      ),
    );
  }
}