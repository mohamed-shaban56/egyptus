import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';

class LegendPageBody extends StatelessWidget {
  const LegendPageBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: double.infinity,
        ),
        Spacer(),
        Image.asset(ImageAssets.legendImage),
        SizedBox(
          height: 50,
        ),
        SizedBox(
          width: 250,
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              Text(
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                "I am the Egyptian writer, and now I will tell you historical stories and legends",
                style: AppStyles.poppinsRegular14.copyWith(color: Colors.white),
              )
            ],
          ),
        ),
        Spacer(
          flex: 2,
        )
      ],
    );
  }
}
