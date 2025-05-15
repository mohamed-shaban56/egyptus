import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class GuideDetailsImage extends StatelessWidget {
  const GuideDetailsImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 246,
          width: double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(ImageAssets.guideDetailsImage))),
        ),
        // Positioned(
        //     bottom: 0,
        //     child: Container(
        //       height: 30,
        //       width: double.infinity,
        //       decoration: BoxDecoration(
        //           borderRadius: BorderRadius.only(
        //               topLeft: Radius.circular(20),
        //               topRight: Radius.circular(20))),
        //     )),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30))),
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Explore Egypt with the Best Tour Guides!',
                  style: AppStyles.poppinsBold16.copyWith(
                      color: Constant.mainColor, height: 1, fontSize: 13),
                ),
                Text(
                  'Guides',
                  style: AppStyles.poppinsBold16
                      .copyWith(color: Constant.mainColor, fontSize: 15),
                ),
              ],
            ),
          ),
        ),

        // Positioned(
        //   bottom: 0,
        //   left: 0,
        //   right: 0,
        //   child: Column(
        //     children: [
        //       Text(
        //         'Explore Egypt with the Best Tour Guides!',
        //         style: AppStyles.poppinsBold16.copyWith(
        //             color: Constant.mainColor, height: 1, fontSize: 13),
        //       ),
        // Text(
        //   'Guides',
        //   style: AppStyles.poppinsBold16
        //       .copyWith(color: Constant.mainColor, fontSize: 15),
        // ),
        // ],

        IconButton(
            padding: EdgeInsets.only(top: 20, left: 20),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
              size: 27,
            )),
      ],
    );
  }
}
// child: Image.asset(ImageAssets.guideDtailsOvelImsge))
