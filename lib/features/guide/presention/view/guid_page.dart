import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/guide/presention/view/widget/guide_page_header.dart';
import 'package:flutter/material.dart';

import 'widget/gude_page_footer.dart';
import 'widget/guid_details_navigator.dart';

class GuidPage extends StatelessWidget {
  const GuidPage({super.key});
  static const id = 'GuidPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover, image: AssetImage(ImageAssets.guideImage))),
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 25, right: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                  padding: EdgeInsets.all(0),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 25,
                  )),
              SizedBox(
                height: 80,
              ),
              GuidePageHeader(),
              Spacer(),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  GuidPageFooter(),
                  Positioned(
                      bottom: 50, right: 40, child: GuideDetailsNavigator())
                ],
              ),
              SizedBox(
                height: 100,
              )
            ],
          ),
        ),
      ),
    );
  }
}
