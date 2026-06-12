import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MovieCardShimmer
    extends StatelessWidget {

  const MovieCardShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      margin:
          const EdgeInsets.all(8),

      child: Row(
        children: [

          Shimmer.fromColors(
            baseColor:
                Colors.grey.shade300,
            highlightColor:
                Colors.grey.shade100,

            child: Container(
              width: 100,
              height: 150,
              color: Colors.white,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [

                Shimmer.fromColors(
                  baseColor:
                      Colors.grey
                          .shade300,
                  highlightColor:
                      Colors.grey
                          .shade100,

                  child: Container(
                    height: 20,
                    color:
                        Colors.white,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Shimmer.fromColors(
                  baseColor:
                      Colors.grey
                          .shade300,
                  highlightColor:
                      Colors.grey
                          .shade100,

                  child: Container(
                    height: 20,
                    width: 100,
                    color:
                        Colors.white,
                  ),
                ),

                const SizedBox(
                  height: 10,
                ),

                Shimmer.fromColors(
                  baseColor:
                      Colors.grey
                          .shade300,
                  highlightColor:
                      Colors.grey
                          .shade100,

                  child: Container(
                    height: 20,
                    width: 150,
                    color:
                        Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}