import 'dart:ui';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:flutter/material.dart';
import 'container_section2_info.dart';

class ContainerSection2 extends StatelessWidget {
  const ContainerSection2({super.key, required this.tripeModel});
  final TripeModel tripeModel;
  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Image.asset(
        ImageAssets.camal,
        fit: BoxFit.cover,
        height: 74,
        width: double.infinity,
      ),
      ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: Container(
              height: 74,
              width: double.infinity,
              child: ContainerSection2Info(
                tripeModel: tripeModel,
              ),
            ),
          ),
        ),
      )
    ]);
  }
}
