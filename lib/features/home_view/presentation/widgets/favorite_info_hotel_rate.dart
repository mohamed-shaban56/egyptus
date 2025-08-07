import 'package:flutter/material.dart';

class FovoriteInfoHotelRate extends StatelessWidget {
  const FovoriteInfoHotelRate({super.key, required this.rate});
  final num rate;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.star,
          color: Colors.amber,
        ),
        Icon(
          Icons.star,
          color: Colors.amber,
        ),
        Icon(
          Icons.star,
          color: Colors.amber,
        ),
        SizedBox(
          width: 4,
        ),
        Text(
          rate.toString(),
        )
      ],
    );
  }
}
