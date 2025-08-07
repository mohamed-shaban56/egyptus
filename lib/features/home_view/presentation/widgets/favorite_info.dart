import 'package:egyptus/features/home_view/presentation/widgets/favorite_info_hotel_rate.dart';
import 'package:egyptus/features/home_view/presentation/widgets/favorite_info_location.dart';
import 'package:egyptus/features/home_view/presentation/widgets/favorite_info_musum_time.dart';
import 'package:egyptus/features/home_view/presentation/widgets/favorite_info_name.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';

import 'package:flutter/material.dart';

class FavoriteInfo extends StatelessWidget {
  const FavoriteInfo({
    super.key,
    required this.object,
    required this.index,
  });

  final dynamic object;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FavoriteInfoName(object: object, index: index),
          FovoriteInfoLocation(
            object: object,
          ),
          SizedBox(
            height: 19,
          ),
          object is HotelModel
              ? FovoriteInfoHotelRate(
                  rate: object.rate,
                )
              : FavoriteInfoMusumTime(),
        ],
      ),
    );
  }
}
