import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/presention/view/every_guide_details.dart';
import 'package:flutter/material.dart';
import 'guide_image.dart';
import 'guide_info.dart';

class Guidelistviewitem extends StatelessWidget {
  const Guidelistviewitem({super.key, required this.guideModel});

  final GuideModel guideModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    EveryGuideDetails(guideModel: guideModel)));
      },
      child: Container(
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.2),
              spreadRadius: 1,
              blurRadius: 3)
        ]),
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
          color: Colors.white,
          child: Padding(
            padding:
                const EdgeInsets.only(top: 15, right: 15, left: 15, bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GuideImage(
                  image: guideModel.imageUrl,
                ),
                GuideInfo(
                  rate: guideModel.rate,
                  firstName: guideModel.firstName,
                  secondName: guideModel.lastName,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
