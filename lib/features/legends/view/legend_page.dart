import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/legends/view/legend_page_info.dart';
import 'package:egyptus/features/legends/view/widget/legend_book.dart';

import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'widget/legend_page_body.dart';

PageController pageController = PageController();

class LegendPage extends StatelessWidget {
  const LegendPage({super.key});
  static const id = 'LegendPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Constant.mainColor,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
        backgroundColor: Constant.mainColor,
        body: Column(
          children: [
            Expanded(
              child: PageView(
                controller: pageController,
                children: [LegendPageBody(), LegendPageInfo(), LegendBook()],
              ),
            ),
            SizedBox(
              height: 40,
            ),
            SmoothPageIndicator(
              controller: pageController,
              count: 3,
              effect: ExpandingDotsEffect(dotHeight: 12),
            ),
            SizedBox(
              height: 60,
            ),
          ],
        ));
  }
}
