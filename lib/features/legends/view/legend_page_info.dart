import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';

class LegendPageInfo extends StatelessWidget {
  const LegendPageInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Constant.mainColor,
        body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: double.infinity,
              ),
              Container(
                  height: 578,
                  width: 316,
                  decoration: BoxDecoration(
                    color: Color(0xffEBD778),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(100),
                        bottomRight: Radius.circular(100)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Image.asset(ImageAssets.legendPageInfoImage),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            '"In the land of the pharaohs, where walls whisper stories carved thousands of years ago, life was more than just reality—it was a world filled with magic, gods, and mysterious curses. In Ancient Egypt, everything had a story, and every phenomenon had a mythical explanation—from the sun rising in Ra’s celestial boat to Horus avenging his father against Set, and the deadly curses inscribed on the tombs of kings. Among the secrets of temples and the corridors of pyramids, the Egyptians lived in a world where life revolved around pleasing the gods, seeking immortality, and the eternal battle between good and evil. What secrets do these myths hold? And which mysteries are still waiting to be uncovered?"',
                            style: AppStyles.poppinsRegular11
                                .copyWith(color: Color(0xff020032)),
                          ),
                        ),
                      ),
                    ],
                  ))
            ]));
  }
}
