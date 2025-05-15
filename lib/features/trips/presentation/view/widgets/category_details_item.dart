import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:flutter/material.dart';

import 'container_section1.dart';
import 'container_section2.dart';

class CategoryDetailsItem extends StatelessWidget {
  const CategoryDetailsItem({super.key, required this.tripeModel});
  final TripeModel tripeModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          ContainerSection1(
            image: tripeModel.imgeauarl,
          ),
          ContainerSection2(
            tripeModel: tripeModel,
          )
        ],
      ),
    );
  }
}
