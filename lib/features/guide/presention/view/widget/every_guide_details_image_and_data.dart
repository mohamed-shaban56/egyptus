import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/presention/view/widget/every_guid_details_data.dart';
import 'package:egyptus/features/guide/presention/view/widget/every_guide_details_booking.dart';
import 'package:flutter/material.dart';

// import 'every_guide_details_booking.dart';

class EveryGuideDetailsIamgeAndData extends StatelessWidget {
  const EveryGuideDetailsIamgeAndData({
    super.key,
    required this.guideModel,
  });
  final GuideModel guideModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          child: Row(
            children: [
              Text(
                guideModel.firstName,
                style: AppStyles.inikaRegular32.copyWith(height: 1.6),
              ),
              SizedBox(
                width: 10,
              ),
              Text(
                guideModel.lastName,
                style: AppStyles.inikaRegular32.copyWith(height: 1.6),
              ),
            ],
          ),
        ),
        Container(
          height: 300,
          width: double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      "https://egyptos.runasp.net/${guideModel.imageUrl}"))),
        ),
        SizedBox(
          height: 10,
        ),
        EveryGuidDetailsData(
          guideModel: guideModel,
        ),
        Spacer(),
        EveryGuideDetailsBooking(
          id: guideModel.id,
        )
      ],
    );
  }
}
