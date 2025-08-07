import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/musuim/view/widget/museum_page_background_info.dart';
import 'package:egyptus/features/musuim/view/widget/musume_page_listView.dart';
import 'package:flutter/material.dart';

class MusumepageBody extends StatelessWidget {
  const MusumepageBody({super.key, required this.togle});
  final bool togle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(ImageAssets.museumBackground)),
            ),
            child: MuseumPageBackgroundInfo()),
        MusumePageListView()
      ],
    );
  }
}
