import 'package:flutter/material.dart';

class GuideImage extends StatelessWidget {
  const GuideImage({
    super.key,
    required this.image,
  });
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 142,
      width: 130,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage("https://egyptos.runasp.net/$image"))),
    );
  }
}
