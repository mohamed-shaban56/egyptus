import 'package:cached_network_image/cached_network_image.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:flutter/material.dart';

import 'hotel_info_Section1.dart';
import 'hotel_info_section2.dart';

class HotelPageItem extends StatelessWidget {
  const HotelPageItem({super.key, required this.hotelModel});
  final HotelModel hotelModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 216,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: "https://egyptos.runasp.net/${hotelModel.image}",
              placeholder: (context, url) => Center(
                child: CircularProgressIndicator(),
              ),
              errorWidget: (context, url, error) => Icon(Icons.error),
              fit: BoxFit.cover,
            ),
            Positioned(
              height: 80,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: HotelInfoSection1(
                  hotelModel: hotelModel,
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: HotelInfoSection2(
                  hotelModel: hotelModel,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
// Container(
//       height: 216,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         image: DecorationImage(
//             fit: BoxFit.cover,
//             image:
//                 NetworkImage("https://egyptos.runasp.net/${hotelModel.image}")),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             HotelInfoSection1(
//               hotelModel: hotelModel,
//             ),
//             Spacer(),
//             HotelInfoSection2(
//               hotelModel: hotelModel,
//             ),
//           ],
//         ),
//       ),
//     );
