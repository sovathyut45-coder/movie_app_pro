// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:movie_app_pro/core/constants/image_constants.dart';
// import 'package:movie_app_pro/core/widget/movie_detail_shimmer.dart';
// import 'package:movie_app_pro/modules/favorite/controller/favorite_controller.dart';
// import 'package:movie_app_pro/modules/movie_detail/controller/movie_detail_controller.dart';
// import 'package:movie_app_pro/modules/watchList/controller/watch_list_controller.dart';

// class MovieDetailView extends GetView<MovieDetailController> {
//   const MovieDetailView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final FavoriteController favoriteController = Get.find<FavoriteController>();
//     final WatchListController watchListController = Get.find<WatchListController>();
    
//     return Scaffold(
//       appBar: AppBar(
//         title: Obx(
//           () => Text(
//             controller.movie.value?.title ?? 'Movie Detail',
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ),
//         centerTitle: true,
//         // ✅ Fixed: Wrap actions in a constrained Row / use proper layout
//         actions: [
//           // ✅ Only put necessary widgets here, no extra unconstrained Row
//           Obx(
//             () {
//               final movie = controller.movie.value;
//               return IconButton(
//                 onPressed: movie != null
//                     ? () => favoriteController.toggleFavorite(movie)
//                     : null,
//                 icon: Icon(
//                   movie != null && favoriteController.isFavorite(movie.id)
//                       ? Icons.favorite
//                       : Icons.favorite_border,
//                   color: Colors.red,
//                 ),
//               );
//             },
//           ),
//           Obx(
//             () {
//               final movie = controller.movie.value;
//               return IconButton(
//                 onPressed: movie != null
//                     ? () => watchListController.toggleWatchList(movie)
//                     : null,
//                 icon: Icon(
//                   movie != null && watchListController.isWatchList(movie.id)
//                       ? Icons.bookmark
//                       : Icons.bookmark_border,
//                 ),
//               );
//             },
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),

//       body: Obx(
//         () {
//           if (controller.isLoading.value) {
//             return const MovieDetailShimmer();
//           }

//           if (controller.errorMessage.isNotEmpty) {
//             return Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Icon(Icons.error_outline, size: 50, color: Colors.red),
//                     const SizedBox(height: 10),
//                     Text(
//                       controller.errorMessage.value,
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(fontSize: 14),
//                     ),
//                     const SizedBox(height: 10),
//                     ElevatedButton(
//                       onPressed: () {
//                         final int movieId = Get.arguments as int;
//                         controller.getMovieDetails(movieId);
//                       },
//                       child: const Text('សាកល្បងម្តងទៀត'),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }

//           final movie = controller.movie.value;
//           if (movie == null) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           return SingleChildScrollView(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   color: Colors.grey[200],
//                   child: Image.network(
//                     '${ImageConstants.imageBaseUrl}${movie.posterPath}',
//                     width: double.infinity,
//                     height: 250,
//                     fit: BoxFit.cover,
//                     loadingBuilder: (context, child, loadingProgress) {
//                       if (loadingProgress == null) return child;
//                       return const Center(child: CircularProgressIndicator(strokeWidth: 2));
//                     },
//                     errorBuilder: (context, error, stackTrace) {
//                       return const SizedBox(
//                         height: 250,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(Icons.image_not_supported, size: 32, color: Colors.grey),
//                             Text("គ្មានរូបភាព", style: TextStyle(fontSize: 10))
//                           ],
//                         ),
//                       );
//                     },
//                   ),
//                 ),

//                 const SizedBox(height: 16),

//                 Text(
//                   movie.title,
//                   style: const TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),

//                 Text(
//                   'ពិន្ទុវាយតម្លៃ: ${movie.voteAverage.toStringAsFixed(1)}',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blueGrey,
//                   ),
//                 ),

//                 const SizedBox(height: 8),
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blue,
//                       foregroundColor: Colors.white,
//                     ),
//                     onPressed: () {
//                       controller.watchTrailer(movie.id);
//                     },
//                     icon: const Icon(Icons.play_arrow),
//                     label: const Text('Watch Trailer'),
//                   ),
//                 ),

//                 const SizedBox(height: 16),

//                 Text(
//                   movie.overview,
//                   style: const TextStyle(height: 1.5),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }


// ========================================= Version 2 =========================================

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:movie_app_pro/core/constants/image_constants.dart';
import 'package:movie_app_pro/core/widget/movie_detail_shimmer.dart';
import 'package:movie_app_pro/modules/favorite/controller/favorite_controller.dart';
import 'package:movie_app_pro/modules/movie_detail/controller/movie_detail_controller.dart';
import 'package:movie_app_pro/modules/watchList/controller/watch_list_controller.dart';

class MovieDetailView extends GetView<MovieDetailController> {
  const MovieDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteController favoriteController = Get.find<FavoriteController>();
    final WatchListController watchListController = Get.find<WatchListController>();

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(
            controller.movie.value?.title ?? 'Movie Detail',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        centerTitle: true,
        //backgroundColor: Colors.blueGrey[900],
        elevation: 4,
        shadowColor: Colors.black26,
        actions: [
          Obx(
            () {
              final movie = controller.movie.value;
              return IconButton(
                tooltip: 'Add to Favorites',
                onPressed: movie != null
                    ? () => favoriteController.toggleFavorite(movie)
                    : null,
                icon: Icon(
                  movie != null && favoriteController.isFavorite(movie.id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.redAccent,
                  size: 26,
                ),
              );
            },
          ),
          Obx(
            () {
              final movie = controller.movie.value;
              return IconButton(
                tooltip: 'Add to Watchlist',
                onPressed: movie != null
                    ? () => watchListController.toggleWatchList(movie)
                    : null,
                icon: Icon(
                  movie != null && watchListController.isWatchList(movie.id)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: Colors.amberAccent,
                  size: 26,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: Obx(
        () {
          if (controller.isLoading.value) {
            return const MovieDetailShimmer();
          }

          if (controller.errorMessage.isNotEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: Colors.redAccent),
                    const SizedBox(height: 16),
                    Text(
                      controller.errorMessage.value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 15, color: Colors.black87),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        final int movieId = Get.arguments as int;
                        controller.getMovieDetails(movieId);
                      },
                      child: const Text('សាកល្បងម្តងទៀត', style: TextStyle(fontSize: 15)),
                    ),
                  ],
                ),
              ),
            );
          }

          final movie = controller.movie.value;
          if (movie == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Poster with Gradient Overlay
                Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 320,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Image.network(
                        '${ImageConstants.imageBaseUrl}${movie.posterPath}',
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.image_not_supported, size: 48, color: Colors.grey),
                              SizedBox(height: 8),
                              Text("គ្មានរូបភាព", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            ],
                          );
                        },
                      ),
                    ),
                    // Optionally add a gradient overlay
                    Container(
                      height: 320,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.6),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Movie Title
                      Text(
                        movie.title,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                          //color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Rating Row
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 22),
                          const SizedBox(width: 6),
                          Text(
                            'ពិន្ទុវាយតម្លៃ: ${movie.voteAverage.toStringAsFixed(1)} / 10',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w500,
                              //color: Colors.blueGrey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Watch Trailer Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                            elevation: 3,
                            shadowColor: Colors.blueAccent.withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => controller.watchTrailer(movie.id),
                          icon: const Icon(Icons.play_circle_fill, size: 22),
                          label: const Text(
                            'Watch Trailer',
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Overview Section
                      const Text(
                        'រឿងរ៉ាវ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          //color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        movie.overview.isNotEmpty 
                            ? movie.overview 
                            : 'មិនមានព័ត៌មានសង្ខេបសម្រាប់ខ្សែភាពយន្តនេះទេ។',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                          //color: Colors.black54,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}