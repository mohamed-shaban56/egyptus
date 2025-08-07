import 'package:flutter/material.dart';

class MuseumPageImage extends StatelessWidget {
  const MuseumPageImage({
    super.key,
    required this.image,
  });

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      width: 122,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage('https://egyptos.runasp.net/$image')),
          borderRadius: BorderRadius.circular(5)),
    );
  }
}
