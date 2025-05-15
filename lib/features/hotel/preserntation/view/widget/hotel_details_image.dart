import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class HotelDetailsImage extends StatelessWidget {
  const HotelDetailsImage({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
        child: CachedNetworkImage(
          imageUrl: "https://egyptos.runasp.net/$image",
          placeholder: (context, url) => Center(
            child: CircularProgressIndicator(),
          ),
          errorWidget: (context, url, error) => Icon(Icons.error),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
