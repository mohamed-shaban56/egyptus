import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/view/widgets/active_artificats_places.dart';
import 'package:egyptus/features/artificats/view/widgets/unActive_artificat_places.dart';
import 'package:flutter/material.dart';

class ActiveAndUnactiveArtificatPlaces extends StatelessWidget {
  const ActiveAndUnactiveArtificatPlaces(
      {super.key, required this.flage, required this.artificatsModel});
  final bool flage;
  final ArtificatsModel artificatsModel;
  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
        firstChild: UnactiveArtificatPlaces(
          image: artificatsModel.image,
        ),
        secondChild: ActiveArtificatsPlaces(
          artificatsModel: artificatsModel,
        ),
        crossFadeState:
            flage ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        duration: Duration(seconds: 1));
  }
}
