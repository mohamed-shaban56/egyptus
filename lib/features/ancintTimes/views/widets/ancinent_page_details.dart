// import 'package:egyptus/core/style.dart';
import 'package:egyptus/features/ancintTimes/data/model/ancient_time_model.dart';
import 'package:egyptus/features/ancintTimes/views/widets/ancient_page_item.dart';
import 'package:egyptus/features/ancintTimes/views/widets/anicint_page_title.dart';
import 'package:egyptus/features/ancintTimes/views/widets/anitcient_page_backgrount.dart';
import 'package:flutter/material.dart';

class AncinentPageDetails extends StatelessWidget {
  const AncinentPageDetails({super.key, required this.ancientTimedata});
  final AncientTimeModel ancientTimedata;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        // background
        AncientPageBackgrount(
          image: ancientTimedata.image,
        ),

        //item over background
        Positioned(
          top: MediaQuery.sizeOf(context).height / 2.6,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: AnicentPageItem(
              ancientTimeData: ancientTimedata,
            ),
          ),
        ),

        //title
        Positioned(
            top: MediaQuery.sizeOf(context).height / 6,
            left: 40,
            child: AnicentPageTitle(
              periodOfThisArea: ancientTimedata.timeOfMangement,
              title: ancientTimedata.title,
            )),

        //logo next history
        // Positioned(
        //   left: 100,
        //   bottom: 240,
        //   child: RotatedBox(
        //     quarterTurns: 7,
        //     child: Text(
        //       ancientTimedata.title,
        //       style: Style.inknutAntiquaFont
        //           .copyWith(fontSize: 13, color: Color(0xFFD778E5)),
        //     ),
        //   ),
        // ),
      ]),
    );
  }
}
