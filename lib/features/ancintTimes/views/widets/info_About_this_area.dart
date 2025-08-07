import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class infoAboutThisArea extends StatelessWidget {
  const infoAboutThisArea({super.key, required this.description});
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 220,
          child: Wrap(
            children: [
              Text(
                maxLines: 6,
                description,
                style:
                    AppStyles.inikaRegular16.copyWith(color: Color(0xffEBD778)),
              )
            ],
          ),
        )
      ],
    );
  }
}
