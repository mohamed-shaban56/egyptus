import 'package:flutter/material.dart';

class UnactiveArtificatPlaces extends StatelessWidget {
  const UnactiveArtificatPlaces({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 242,
      width: 200,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage("https://egyptos.runasp.net/$image")),
          borderRadius: BorderRadius.circular(16)),
    );
  }
}
