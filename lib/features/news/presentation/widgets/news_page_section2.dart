import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class NewsPageSection2 extends StatelessWidget {
  const NewsPageSection2({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Container(
        //   height: 140,
        //   width: 290,
        //   decoration: BoxDecoration(
        //       color: Colors.red,
        //       borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40))),
        // ),
        Container(
          width: 290,
          height: 555,
          decoration: BoxDecoration(
              color: Constant.mainColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(40))),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Portsaid',
                          style: AppStyles.poppinsMedum20.copyWith(
                              fontSize: 13, color: Colors.white, height: 2),
                        ),
                        Container(
                          height: 2,
                          width: 200,
                          color: Colors.white,
                        ),
                        Text(
                          'Portsaid Trip Program',
                          style: AppStyles.poppinsMedum20.copyWith(
                              fontSize: 11, color: Colors.white, height: 2),
                        ),
                        ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: 200),
                            child: NewsPageSectionDay1()),
                        Container(
                          height: 2,
                          width: 200,
                          color: Colors.white,
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: 200),
                            child: NewsPageSectionDay1()),
                      ],
                    ),
                    Spacer(),
                    Container(
                      height: 90,
                      width: 2,
                      color: Colors.white,
                    ),
                    RotatedBox(
                      quarterTurns: 3,
                      child: Text(
                        'November 28/11 ',
                        style: AppStyles.poppinsRegular10
                            .copyWith(color: Colors.white),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class NewsPageSectionDay1 extends StatelessWidget {
  const NewsPageSectionDay1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Day 2 :',
          style: AppStyles.poppinsMedum20
              .copyWith(fontSize: 10, color: Colors.white, height: 2),
        ),
        Text(
          '. Breakfast at the hotel.',
          style: AppStyles.poppinsMedum20
              .copyWith(fontSize: 10, color: Colors.white, height: 2),
        ),
        Text(
          '. Tour of portsaid’s  historical landmarks: Philae Temple, the High Dam, and the Unfinished Obelisk.',
          style: AppStyles.poppinsMedum20
              .copyWith(fontSize: 10, color: Colors.white, height: 2),
        ),
        Text(
          '. Free time for souvenir shopping and photos',
          style: AppStyles.poppinsMedum20
              .copyWith(fontSize: 10, color: Colors.white, height: 2),
        ),
        Text(
          '. Lunch at a local helnan restaurant..',
          style: AppStyles.poppinsMedum20
              .copyWith(fontSize: 10, color: Colors.white, height: 2),
        ),
      ],
    );
  }
}
