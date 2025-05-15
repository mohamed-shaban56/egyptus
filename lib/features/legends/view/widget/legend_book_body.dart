import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/legends/view/widget/legend_book_defination.dart';
import 'package:egyptus/features/legends/view/widget/legend_book_defination1.dart';
import 'package:egyptus/features/legends/view/widget/legend_book_defination2.dart';
import 'package:egyptus/features/legends/view/widget/legend_book_defination3.dart';
import 'package:flutter/material.dart';

class legendBookBody extends StatelessWidget {
  const legendBookBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 80, top: 20),
              child: Image.asset(ImageAssets.legendBookEye),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Image.asset(ImageAssets.legendBookSimple),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 130,
                child: Text(
                  'The Myth of Osiris, Isis, and Set',
                  style: AppStyles.poppinsSemiBold13.copyWith(height: 1),
                ),
              ),
              SizedBox(
                width: 20,
              ),
              Image.asset(ImageAssets.legendBookAncinetPepol)
            ],
          ),
        ),
        legendbookdefination(),
        legendBookDefination1(),
        LegendBookDefination2(),
        LegendBookDefination3(),
      ],
    );
  }
}
