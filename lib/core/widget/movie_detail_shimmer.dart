import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class MovieDetailShimmer
    extends StatelessWidget {

  const MovieDetailShimmer({
    super.key,
  });

  Widget buildBox({
    double? width,
    required double height,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor:
          Colors.grey.shade100,

      child: Container(
        width: width,
        height: height,
        color: Colors.white,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          // Backdrop
          buildBox(
            width: double.infinity,
            height: 250,
          ),

          Padding(
            padding:
                const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                buildBox(
                  width: 250,
                  height: 30,
                ),

                const SizedBox(
                  height: 20,
                ),

                buildBox(
                  width: 100,
                  height: 20,
                ),

                const SizedBox(
                  height: 20,
                ),

                buildBox(
                  width: double.infinity,
                  height: 15,
                ),

                const SizedBox(
                  height: 8,
                ),

                buildBox(
                  width: double.infinity,
                  height: 15,
                ),

                const SizedBox(
                  height: 8,
                ),

                buildBox(
                  width: 200,
                  height: 15,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}