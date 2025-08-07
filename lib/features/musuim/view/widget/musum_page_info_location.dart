import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class MuseumPageInfoLocation extends StatelessWidget {
  const MuseumPageInfoLocation({
    super.key,
    required this.location,
  });
  final String? location;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          FontAwesomeIcons.locationDot,
          color: Colors.red,
          size: 17,
        ),
        SizedBox(
          width: 10,
        ),
        Text(
          location ?? '',
          style: AppStyles.poppinsSemiBold14.copyWith(fontSize: 12),
        ),
      ],
    );
  }
}
