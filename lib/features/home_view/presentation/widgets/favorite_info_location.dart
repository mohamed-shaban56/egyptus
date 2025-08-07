import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
// import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class FovoriteInfoLocation extends StatelessWidget {
  const FovoriteInfoLocation({
    super.key,
    required this.object,
  });

  final dynamic object;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          FontAwesomeIcons.locationDot,
          size: 15,
          color: Colors.red,
        ),
        SizedBox(
          width: 5,
        ),
        object is HotelModel
            ? Text(
                object.location,
                style: AppStyles.poppinsRegular11,
              )
            : Text(
                object.appAddress,
                style: AppStyles.poppinsRegular11,
              )
      ],
    );
  }
}
