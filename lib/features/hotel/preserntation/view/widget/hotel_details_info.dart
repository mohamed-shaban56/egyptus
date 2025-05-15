import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class HotelDetailsInfo extends StatelessWidget {
  const HotelDetailsInfo({super.key, required this.hotelModel});
  final HotelModel hotelModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.all(0),
          leading: Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
                color: Color(0xffEBD778),
                borderRadius: BorderRadius.circular(3)),
            child: Icon(
              FontAwesomeIcons.locationDot,
              color: Constant.mainColor,
              size: 18,
            ),
          ),
          title: Text(
            hotelModel.adress,
            style:
                AppStyles.poppinsRegular12.copyWith(color: Color(0xffEBD778)),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.all(0),
          leading: Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
                color: Color(0xffEBD778),
                borderRadius: BorderRadius.circular(3)),
            child: Icon(
              FontAwesomeIcons.computer,
              color: Constant.mainColor,
              size: 18,
            ),
          ),
          title: Text(
            maxLines: 3,
            hotelModel.wbsite,
            style:
                AppStyles.poppinsRegular12.copyWith(color: Color(0xffEBD778)),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.all(0),
          leading: Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
                color: Color(0xffEBD778),
                borderRadius: BorderRadius.circular(3)),
            child: Icon(
              FontAwesomeIcons.phone,
              size: 18,
            ),
          ),
          title: Text(
            hotelModel.phone,
            style:
                AppStyles.poppinsRegular12.copyWith(color: Color(0xffEBD778)),
          ),
        ),
        ListTile(
          contentPadding: EdgeInsets.all(0),
          leading: Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
                color: Color(0xffEBD778),
                borderRadius: BorderRadius.circular(3)),
            child: Icon(
              FontAwesomeIcons.facebook,
              size: 18,
              color: Constant.mainColor,
            ),
          ),
          title: Text(
            hotelModel.faceBook,
            style:
                AppStyles.poppinsRegular12.copyWith(color: Color(0xffEBD778)),
          ),
        ),
      ],
    );
  }
}
