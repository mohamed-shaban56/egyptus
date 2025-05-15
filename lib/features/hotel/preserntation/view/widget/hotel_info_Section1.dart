import 'dart:ui';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class HotelInfoSection1 extends StatelessWidget {
  const HotelInfoSection1({super.key, required this.hotelModel});
  final HotelModel hotelModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      getTextFormate(hotelModel.name, hotelModel.name.length),
                      style: AppStyles.poppinsSemiBold18
                          .copyWith(color: Colors.white),
                    ),
                    Row(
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
                        Text(hotelModel.locationName,
                            style: AppStyles.poppinsRegular12
                                .copyWith(color: Color(0xffFFFFFF))),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
        Spacer(),
        ClipRRect(
          borderRadius: BorderRadius.circular(3),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              width: 100,
              height: 56,
              decoration:
                  BoxDecoration(borderRadius: BorderRadius.circular(16)),
              child: Center(
                child: Text(
                  '${hotelModel.price} EGP',
                  style:
                      AppStyles.poppinsSemiBold18.copyWith(color: Colors.white),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}

String getTextFormate(String text, int length) {
  String formateText = length >= 18 ? text.substring(0, 15) : text;
  return formateText;
}
