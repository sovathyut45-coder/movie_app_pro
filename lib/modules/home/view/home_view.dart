// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:get/get.dart';
// import 'package:movie_app_pro/core/widget/movie_card_shimmer.dart';
// import 'package:movie_app_pro/modules/home/controllers/home_controller.dart';
// import 'package:movie_app_pro/modules/home/widgets/movie_card.dart';
// import 'package:movie_app_pro/routes/app_routes.dart';

// class HomeView extends GetView<HomeController>{
//   const HomeView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Home'),
//         actions: [
//           IconButton(
//             onPressed: () {
//               Get.toNamed(Routes.SEARCH);
//             },
//             icon: const Icon(Icons.search),
//           ),
//           IconButton(
//             onPressed: () {
//               Get.toNamed(Routes.FAVORITES);
//             },
//             icon: const Icon(Icons.favorite_rounded),
//           ),
//           IconButton(
//             onPressed: () {
//               Get.toNamed(Routes.WATCHLIST);
//             },
//             icon: const Icon(Icons.bookmark),
//           ),
//           IconButton(
//             onPressed: () {
//               Get.toNamed(Routes.SETTING);
//             },
//             icon: const Icon(Icons.settings),
//           ),
//         ],
//       ),
//       body: Obx(() {

//         if (controller.isLoading.value) {
//           return ListView.builder(
//             itemCount: 8,
//             itemBuilder: (_, __){
//               return const MovieCardShimmer();
//             },
//           );
//         }

//         if (controller.errorMessage.isNotEmpty) {
//           return Center(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [

//                 const Icon(
//                   Icons.error_outline,
//                   size: 50,
//                 ),

//                 const SizedBox(height: 10),

//                 Text(
//                   controller.errorMessage.value,
//                   textAlign: TextAlign.center,
//                 ),

//                 const SizedBox(height: 10),

//                 ElevatedButton(
//                   onPressed: () {
//                     controller.getTrendingMovies();
//                   },
//                   child: const Text(
//                     'Retry',
//                   ),
//                 ),
//               ],
//             ),
//           );
//         }

//          if (controller.movies.isEmpty) {
//             return const Center(
//               child: Text(
//                 'No Movies Found',
//               ),
//             );
//           }

//         return ListView.builder(
//           controller: controller.scrollController,
//           itemCount: controller.movies.length + 1,
//           itemBuilder: (context, index) {
//             if (index == controller.movies.length) {
//               return Obx(
//                 ()=> controller.isLoadingMore.value ? 
//                 const Padding(
//                   padding: EdgeInsets.all(16),
//                   child: Center(
//                      child: CircularProgressIndicator(),
//                   ),
//                 ) : const SizedBox(),
//               );
//             }
//             final movie = controller.movies[index];

//               return MovieCard(
//                     movie: movie,
//                     onTap: () {
//                       Get.toNamed(
//                         Routes.MOVIE_DETAIL,
//                         arguments: movie.id,
//                       );
//                     },
//                   );
//                 },
//               );
//             })
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/core/widget/movie_card_shimmer.dart';
import 'package:movie_app_pro/modules/home/controllers/home_controller.dart';
import 'package:movie_app_pro/modules/home/widgets/movie_card.dart';
import 'package:movie_app_pro/routes/app_routes.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Home',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            //color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(Routes.SEARCH),
            icon: const Icon(Icons.search, size: 22),
          ),
          IconButton(
            onPressed: () => Get.toNamed(Routes.FAVORITES),
            icon: const Icon(Icons.favorite_border, size: 22),
          ),
          IconButton(
            onPressed: () => Get.toNamed(Routes.WATCHLIST),
            icon: const Icon(Icons.bookmark_border, size: 22),
          ),
          IconButton(
            onPressed: () => Get.toNamed(Routes.SETTING),
            icon: const Icon(Icons.settings_outlined, size: 22),
          ),
        ],
      ),
      body: Obx(() {
        // Loading state
        if (controller.isLoading.value) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: 8,
            itemBuilder: (_, __) => const MovieCardShimmer(),
          );
        }

        // Error state
        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 60,
                    color: Colors.white54,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    controller.errorMessage.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => controller.getTrendingMovies(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Retry',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // Empty state
        if (controller.movies.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.movie_outlined,
                  size: 60,
                  color: Colors.white38,
                ),
                SizedBox(height: 16),
                Text(
                  'No Movies Found',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white60,
                  ),
                ),
              ],
            ),
          );
        }

        // Movie list
        return RefreshIndicator(
          onRefresh: () async => controller.getTrendingMovies(),
          color: Colors.amber,
          backgroundColor: const Color(0xFF1E1E2E),
          child: ListView.builder(
            controller: controller.scrollController,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: controller.movies.length + 1,
            itemBuilder: (context, index) {
              // Loading more indicator
              if (index == controller.movies.length) {
                return Obx(
                  () => controller.isLoadingMore.value
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Center(
                            child: CircularProgressIndicator(color: Colors.amber),
                          ),
                        )
                      : const SizedBox.shrink(),
                );
              }

              final movie = controller.movies[index];
              return MovieCard(
                movie: movie,
                onTap: () => Get.toNamed(
                  Routes.MOVIE_DETAIL,
                  arguments: movie.id,
                ),
              );
            },
          ),
        );
      }),
    );
  }
}