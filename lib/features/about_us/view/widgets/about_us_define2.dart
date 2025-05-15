import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';

class AboutUsDefine2 extends StatelessWidget {
  const AboutUsDefine2({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          decoration: BoxDecoration(
              color: Color(0xffD9D9D9),
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(40),
                  topLeft: Radius.circular(13),
                  bottomLeft: Radius.circular(13))),
          child: Wrap(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    right: 140, top: 10, bottom: 10, left: 10),
                child: Text(
                  'We specialize in curating unforgettable experiencesOffering tailored tour packages, ',
                  style: AppStyles.poppinsRegular14
                      .copyWith(color: Constant.mainColor),
                ),
              )
            ],
          ),
        ),
        Positioned(
          top: -10,
          right: 0,
          child: Transform.rotate(
            angle: 0.1,
            child: Container(
              height: 120,
              width: 130,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(ImageAssets.aboutusSection2)),
                  borderRadius: BorderRadius.circular(13)),
            ),
          ),
        ),
      ],
    );
  }
}
