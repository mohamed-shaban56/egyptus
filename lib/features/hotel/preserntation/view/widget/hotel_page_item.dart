import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/preserntation/view/hotel_details.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_page_item_image.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_page_item_info.dart';
import 'package:flutter/material.dart';

class HotelPageItem extends StatelessWidget {
  const HotelPageItem({super.key, required this.hotelModel});
  final HotelModel hotelModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => HotelDetails(hotelModel: hotelModel)));
      },
      child: Column(
        children: [
          HomePageItemImage(hotelModel: hotelModel),
          HomePageItemInfo(hotelModel: hotelModel)
        ],
      ),
    );
  }
}
