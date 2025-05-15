import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class CardSection2 extends StatelessWidget {
  const CardSection2({super.key, required this.price, required this.time});
  final String time;
  final int price;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          r'$',
          style: TextStyle(fontSize: 14, color: Colors.red),
        ),
        SizedBox(
          width: 2,
        ),
        Text(
          '${price}',
          style: AppStyles.poppinsRegular12
              .copyWith(fontSize: 14, color: Colors.red),
        ),
        SizedBox(
          width: 30,
        ),
        Icon(Icons.schedule),
        SizedBox(
          width: 7,
        ),
        Text(
          'start :${time.substring(0, 10)}',
          style: AppStyles.poppinsRegular14,
        ),
      ],
    );
  }
}
