import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class ArtificatsDetailsBodyInfo extends StatelessWidget {
  const ArtificatsDetailsBodyInfo({super.key, required this.desc});
  final String desc;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Text(
          maxLines: 13,
          desc,
          style: AppStyles.poppinsRegular14.copyWith(color: Color(0xffEBD778)),
        )
      ],
    );
  }
}
