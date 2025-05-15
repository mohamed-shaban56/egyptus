import 'package:flutter/material.dart';

class SuggestPlacessItem extends StatelessWidget {
  const SuggestPlacessItem({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      width: 150,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage("https://egyptos.runasp.net/$image")),
          borderRadius: BorderRadius.circular(8)),
    );
  }
}
