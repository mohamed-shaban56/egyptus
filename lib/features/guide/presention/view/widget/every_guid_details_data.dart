import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/presention/view/widget/guide_info.dart';
import 'package:flutter/material.dart';

class EveryGuidDetailsData extends StatelessWidget {
  const EveryGuidDetailsData({super.key, required this.guideModel});
  final GuideModel guideModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Expertice : ${guideModel.experience}",
              style: AppStyles.poppinsBold16.copyWith(height: 1.5),
            ),
            Spacer(),
            everyGuideDetailsRate(guideModel: guideModel)
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          "Price Per Hour : ${guideModel.pricePerHour}",
          style: AppStyles.poppinsBold16.copyWith(fontSize: 22, height: 1.2),
        ),
        FittedBox(
          child: Text(
            'Email : ${guideModel.email}',
            style: AppStyles.poppinsBold16.copyWith(fontSize: 22, height: 2.5),
          ),
        ),
        Row(
          children: List.generate(
              20,
              (index) => Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Container(
                      height: 1,
                      width: 5,
                      color: Colors.black,
                    ),
                  )),
        ),
        SizedBox(
          height: 20,
        ),
        Text(
          maxLines: 4,
          guideModel.desc,
          style: AppStyles.poppinsSemiBold24.copyWith(fontSize: 18),
        )
      ],
    );
  }
}

class everyGuideDetailsRate extends StatelessWidget {
  const everyGuideDetailsRate({
    super.key,
    required this.guideModel,
  });

  final GuideModel guideModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          clipRate(guideModel.rate),
          style: AppStyles.poppinsBold16.copyWith(height: 1.5),
        ),
        SizedBox(
          width: 5,
        ),
        Icon(
          Icons.star,
          color: Colors.yellow,
        ),
        SizedBox(
          width: 5,
        ),
        Text(
          '(12)',
          style: AppStyles.poppinsRegular16,
        ),
      ],
    );
  }
}
