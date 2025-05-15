import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/presention/view/widget/guide_info.dart';
import 'package:flutter/material.dart';

class TopRatedInfo extends StatelessWidget {
  const TopRatedInfo({
    super.key,
    required this.guideModel,
  });

  final GuideModel guideModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(guideModel.firstName, style: AppStyles.robotoRegular20),
        Row(
          children: [
            Text(
              clipRate(guideModel.rate),
              style: AppStyles.poppinsBold16.copyWith(fontSize: 14, height: 1),
            ),
            Spacer(),
            Icon(
              Icons.star,
              color: Colors.yellow,
            ),
            SizedBox(
              width: 5,
            ),
            Text(
              '(12)',
              style: AppStyles.poppinsRegular12,
            ),
          ],
        ),
      ],
    );
  }
}
