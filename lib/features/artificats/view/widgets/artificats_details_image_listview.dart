import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:flutter/material.dart';

import 'artificats_detailas_image.dart';

class ArtificatsDetailsImageListview extends StatelessWidget {
  ArtificatsDetailsImageListview({super.key, required this.artificatsModel});
  final ArtificatsModel artificatsModel;

  @override
  Widget build(BuildContext context) {
    final List<String> images = [
      artificatsModel.image1,
      artificatsModel.image2,
      artificatsModel.image3,
      artificatsModel.image4
    ];
    return Column(
      children: [
        Spacer(),
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: images
                .map((e) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: ArtificatsDetailasImage(
                        image: e,
                      ),
                    ))
                .toList()),
        SizedBox(
          height: 20,
        )
      ],
    );
  }
}
