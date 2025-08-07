import 'package:flutter/material.dart';

class FavoriteImage extends StatelessWidget {
  const FavoriteImage({
    super.key,
    required this.object,
  });

  final dynamic object;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      width: 150,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image:
                  NetworkImage('https://egyptos.runasp.net/${object.image}')),
          borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              radius: 16,
              child: Icon(
                Icons.favorite,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
