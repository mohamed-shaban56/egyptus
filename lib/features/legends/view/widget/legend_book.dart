import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/legends/view/widget/legend_book_body.dart';
import 'package:flutter/material.dart';

class LegendBook extends StatelessWidget {
  const LegendBook({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Constant.mainColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Container(
                height: 540,
                width: 370,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(ImageAssets.legendBook))),
                child: legendBookBody(),
              ),
            )
          ],
        ));
  }
}
