import 'package:egyptus/core/style.dart';
import 'package:flutter/material.dart';

class AnicentPageTitle extends StatelessWidget {
  const AnicentPageTitle(
      {super.key, required this.title, required this.periodOfThisArea});
  final String title, periodOfThisArea;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 390,
          child: Wrap(
            children: [
              Text(
                title,
                style: Style.inknutAntiquaFont.copyWith(
                    color: Colors.white,
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    height: 1.2),
              ),
            ],
          ),
        ),
        // Text(
        //   periodOfThisArea,
        //   style: Style.inknutAntiquaFont
        //       .copyWith(color: Colors.white, fontSize: 23),
        // ),
      ],
    );
  }
}
