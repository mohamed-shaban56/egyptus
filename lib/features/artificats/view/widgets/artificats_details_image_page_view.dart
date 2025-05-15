import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ArtificatsDetailsPageViewItem extends StatelessWidget {
  const ArtificatsDetailsPageViewItem({
    super.key,
    required this.image,
    this.name,
  });

  final String image;
  final String? name;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage("https://egyptos.runasp.net/$image"))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(25),
            child: Center(
              child: Text(
                name ?? '',
                style: GoogleFonts.inika(fontSize: 32, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
