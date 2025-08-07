import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class TripDetailsReview extends StatelessWidget {
  const TripDetailsReview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 4,
          itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Container(
                  height: 70,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Constant.mainColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'My trip to Aswan was absolutely unforgettable! From the moment I arrived, I was captivated by the citys peaceful atmosphere and breathtaking Nile views. Visiting the Philae Temple on an island in the middle of the river was a magical experience, especially during sunset. The Nubian Village was another',
                      style: AppStyles.poppinsRegular14
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ),
              )),
    );
  }
}
