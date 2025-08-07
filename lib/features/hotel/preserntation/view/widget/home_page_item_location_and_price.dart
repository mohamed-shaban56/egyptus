import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class HotelPageItemInfoLocation extends StatelessWidget {
  const HotelPageItemInfoLocation({
    super.key,
    required this.hotelModel,
  });

  final HotelModel hotelModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(
          FontAwesomeIcons.locationDot,
          size: 16,
          color: Colors.white,
        ),
        SizedBox(
          width: 5,
        ),
        SizedBox(
          width: 5,
        ),
        Text(hotelModel.location,
            style:
                AppStyles.poppinsRegular12.copyWith(color: Color(0xffFFFFFF))),
        Spacer(),
      ],
    );
  }
}
