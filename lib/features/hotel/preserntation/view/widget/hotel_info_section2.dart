import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/preserntation/view/hotel_details.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class HotelInfoSection2 extends StatelessWidget {
  const HotelInfoSection2({super.key, required this.hotelModel});
  final HotelModel hotelModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              FontAwesomeIcons.star,
              size: 18,
              color: Colors.white,
            ),
            SizedBox(
              width: 10,
            ),
            Text(
              '${hotelModel.rate} Stars',
              style: AppStyles.poppinsSemiBold16.copyWith(color: Colors.white),
            )
          ],
        ),
        Spacer(),
        GestureDetector(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => HotelDetails(
                          hotelModel: hotelModel,
                        )));
          },
          child: Container(
            height: 35,
            width: 35,
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(
                      ImageAssets.hotelDetailsNavigatIcon,
                    ))),
          ),
        )
      ],
    );
  }
}
