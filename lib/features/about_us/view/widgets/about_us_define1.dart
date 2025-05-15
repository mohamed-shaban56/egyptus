import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class AboutUsDefine1 extends StatelessWidget {
  const AboutUsDefine1({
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
                  bottomLeft: Radius.circular(40),
                  topRight: Radius.circular(13),
                  bottomRight: Radius.circular(13))),
          child: Padding(
            padding: const EdgeInsets.only(
                left: 140, top: 10, right: 10, bottom: 10),
            child: Text(
              'Welcome to Egyptus! your trusted travelpartner in exploring the wonders of Egypt',
              style: AppStyles.poppinsRegular14
                  .copyWith(color: Constant.mainColor),
            ),
          ),
        ),
        Positioned(
          top: -10,
          left: 0,
          child: Transform.rotate(
            angle: -0.1,
            child: Container(
              height: 120,
              width: 130,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage("asset/image/Component 13.png")),
                  borderRadius: BorderRadius.circular(13)),
            ),
          ),
        ),
      ],
    );
  }
}
