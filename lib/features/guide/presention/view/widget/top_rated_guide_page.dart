import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/presention/view/every_guide_details.dart';
import 'package:egyptus/features/guide/presention/view/widget/top_rated_info.dart';
import 'package:flutter/material.dart';

class TopRatedGuidePage extends StatelessWidget {
  const TopRatedGuidePage({super.key, required this.guideModel});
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
        width: 150,
        height: 240,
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
                Container(
                  height: 142,
                  width: 130,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                              "https://egyptos.runasp.net/${guideModel.imageUrl}"))),
                ),
                TopRatedInfo(guideModel: guideModel)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
