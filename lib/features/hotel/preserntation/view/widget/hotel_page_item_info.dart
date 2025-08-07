import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/clip_word_function.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/home_page_item_info_evaluate.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/home_page_item_location_and_price.dart';
import 'package:flutter/material.dart';

class HomePageItemInfo extends StatelessWidget {
  const HomePageItemInfo({
    super.key,
    required this.hotelModel,
  });

  final HotelModel hotelModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Constant.mainColor,

                const Color.fromARGB(255, 16, 13, 104), // ن// لون وسط ناعم
                const Color.fromARGB(255, 99, 62, 163),
              ]),
          color: Constant.mainColor),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HotelPageInfoNameAndPrice(hotelModel: hotelModel),
            SizedBox(
              height: 7,
            ),
            HotelPageItemInfoLocation(hotelModel: hotelModel),
            SizedBox(
              height: 7,
            ),
            HotelPageItemInfoEvaluate(hotelModel: hotelModel)
          ],
        ),
      ),
    );
  }
}

class HotelPageInfoNameAndPrice extends StatelessWidget {
  const HotelPageInfoNameAndPrice({
    super.key,
    required this.hotelModel,
  });

  final HotelModel hotelModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          get3word(hotelModel.name, 2),
          style: AppStyles.poppinsSemiBold18.copyWith(color: Colors.white),
        ),
        Spacer(),
        Container(
          height: 30,
          width: 70,
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                r'$',
                style: AppStyles.poppinsRegular12.copyWith(fontSize: 15),
              ),
              SizedBox(
                width: 2,
              ),
              Text(
                hotelModel.price.toString(),
                style: AppStyles.poppinsRegular12,
              )
            ],
          ),
        )
      ],
    );
  }
}
