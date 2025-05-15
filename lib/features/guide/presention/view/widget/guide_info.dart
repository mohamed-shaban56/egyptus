import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class GuideInfo extends StatelessWidget {
  const GuideInfo({
    super.key,
    required this.firstName,
    required this.rate,
    required this.secondName,
  });
  final String firstName;
  final String secondName;
  final num rate;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(firstName,
                style: AppStyles.robotoRegular20.copyWith(fontSize: 15)),
            SizedBox(
              width: 5,
            ),
            Text(secondName,
                style: AppStyles.robotoRegular20.copyWith(fontSize: 15)),
          ],
        ),
        SizedBox(
          width: 5,
        ),
        Row(
          children: [
            Text(
              clipRate(rate),
              style: AppStyles.poppinsBold16,
            ),
            // Spacer(),
            SizedBox(
              width: 8,
            ),
            Icon(
              Icons.star,
              color: Colors.yellow,
            ),
            SizedBox(
              width: 2,
            ),
            Icon(
              Icons.star,
              color: Colors.yellow,
            ),
            SizedBox(
              width: 2,
            ),
            Icon(
              Icons.star,
              color: Colors.yellow,
            ),
          ],
        ),
      ],
    );
  }
}

String clipRate(num rate) {
  String ratestr = rate.toString();
  List<String> parts = ratestr.split('.');
  if (parts.length > 1 && parts[1].length > 1) {
    return rate.toStringAsFixed(1);
  }

  return rate.toString();
}
