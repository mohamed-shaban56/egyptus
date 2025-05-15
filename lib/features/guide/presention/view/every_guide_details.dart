import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:flutter/material.dart';
import 'widget/every_guide_details_background.dart';
import 'widget/every_guide_details_image_and_data.dart';

class EveryGuideDetails extends StatelessWidget {
  const EveryGuideDetails({super.key, required this.guideModel});

  final GuideModel guideModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(children: [
      EveryGuideDtailsBackground(),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 0.2),
                    spreadRadius: 1,
                    blurRadius: 3)
              ]),
          child: Card(
            elevation: 3,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 40, left: 20, right: 20, bottom: 20),
              child: EveryGuideDetailsIamgeAndData(
                guideModel: guideModel,
              ),
            ),
          ),
        ),
      ),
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
    ]));
  }
}
