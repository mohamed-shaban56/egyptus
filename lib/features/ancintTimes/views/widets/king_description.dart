import 'package:egyptus/core/style.dart';
import 'package:flutter/material.dart';

class periodOfArea extends StatelessWidget {
  const periodOfArea({super.key, required this.period});
  final String period;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          period,
          style: Style.inknutAntiquaFont
              .copyWith(fontSize: 18, color: Colors.white),
        ),
        Text(
          'year',
          style: Style.inknutAntiquaFont.copyWith(fontSize: 14),
        ),
        SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
