import 'package:egyptus/features/artificats/view/widgets/suggest_placess_item.dart';
import 'package:flutter/material.dart';

class SuggestPlacessListview extends StatelessWidget {
  SuggestPlacessListview({
    super.key,
  });

  final List<String> suggestPlacesImages = [
    "AreaImages/Howard Carter's house in Thebes5.jpeg",
    "AreaImages/Sultan Al-Muayyad Sheikh Mosque5.webp",
    "AreaImages/Serapeum5.jpeg",
    "AreaImages/Titi pyramid set5.jpeg",
    "AreaImages/sphinx5.jpeg",
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: suggestPlacesImages.length,
        itemBuilder: (context, index) => Padding(
              padding: const EdgeInsets.only(right: 10),
              child: SuggestPlacessItem(
                image: suggestPlacesImages[index],
              ),
            ));
  }
}
