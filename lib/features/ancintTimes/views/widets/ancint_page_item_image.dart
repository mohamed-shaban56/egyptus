import 'package:flutter/material.dart';

class AnicientPageItemImage extends StatelessWidget {
  const AnicientPageItemImage(
      {super.key,
      required this.height,
      required this.width,
      required this.image});
  final double height, width;
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
          color: Color(0xFF00005E),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(33), bottomRight: Radius.circular(17)),
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                "https://egyptos.runasp.net/$image",
              ))),
    );
  }
}
