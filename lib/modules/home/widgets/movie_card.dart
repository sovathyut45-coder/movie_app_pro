
// import 'package:flutter/material.dart';
// import 'package:movie_app_pro/core/constants/image_constants.dart';
// import 'package:movie_app_pro/data/models/movie_model.dart';

// class MovieCard extends StatelessWidget {
//   final MovieModel movie;
//   final VoidCallback onTap;
//   const MovieCard({super.key, required this.movie , required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.all(8),
//         child: Row(
//           children: [
//             Container(
//               width: 100,
//               height: 150,
//               color: Colors.grey[200],
//               child: Image.network(
//                 '${ImageConstants.imageBaseUrl}${movie.posterPath}',
//                 fit: BoxFit.cover,
//                 loadingBuilder: (context, child, loadingProgress) {
//                   if (loadingProgress == null) return child;
//                   return const Center(child: CircularProgressIndicator(strokeWidth: 2));
//                 },
//                 errorBuilder: (context, error, stackTrace) {
//                   return const Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(Icons.image_not_supported, size: 32, color: Colors.grey),
//                       Text("គ្មានរូបភាព", style: TextStyle(fontSize: 10))
//                     ],
//                   );
//                 },
//               ),
//             ),
//             SizedBox(width: 12,),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     movie.title,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
      
//                   SizedBox(height: 8,),
      
//                   Text(
//                     "⭐ ${movie.voteAverage}",
//                   ),
      
//                   SizedBox(height: 8,),
      
//                   Text(
//                     movie.releaseDate,
//                     style: const TextStyle(
//                       fontSize: 12,
//                     ),
//                   ),
      
//                 ],
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// ======================================= version 2 ======================================

import 'package:flutter/material.dart';
import 'package:movie_app_pro/core/constants/image_constants.dart';
import 'package:movie_app_pro/data/models/movie_model.dart';

class MovieCard extends StatelessWidget {
  final MovieModel movie;
  final VoidCallback onTap;
  const MovieCard({super.key, required this.movie, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E1E2E), // Dark card background
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Movie Poster
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SizedBox(
                width: 90,
                height: 130,
                child: Image.network(
                  '${ImageConstants.imageBaseUrl}${movie.posterPath}',
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: const Color(0xFF2D2D3F),
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white70,
                        ),
                      ),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: const Color(0xFF2D2D3F),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.image_not_supported,
                            size: 30,
                            color: Colors.white54,
                          ),
                          SizedBox(height: 4),
                          Text(
                            "គ្មានរូបភាព",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Movie Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Rating
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        movie.voteAverage.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Release Date
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 14,
                        color: Colors.white54,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        movie.releaseDate.isNotEmpty
                            ? movie.releaseDate
                            : "Unknown",
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}