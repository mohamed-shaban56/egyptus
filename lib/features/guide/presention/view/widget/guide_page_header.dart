import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';

class GuidePageHeader extends StatelessWidget {
  const GuidePageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'We’re',
          style: AppStyles.portLligatSans55.copyWith(height: .3),
        ),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            children: [
              Text(
                'Egyptions',
                style: AppStyles.portLligatSans55.copyWith(height: .3),
              ),
              Image.asset(
                ImageAssets.egyptousSymple,
                width: 120,
                height: 120,
              )
            ],
          ),
        ),
        Row(
          children: [
            Text(
              'let’s Guide you to see  ',
              style: AppStyles.poppinsSemiBold16.copyWith(
                  fontWeight: FontWeight.w500, color: Colors.white, height: .3),
            ),
            Text(
              'Egypt',
              style: AppStyles.poppinsSemiBold24.copyWith(
                  color: Color(0xffEBD778),
                  fontWeight: FontWeight.w600,
                  height: .3),
            ),
          ],
        ),
      ],
    );
  }
}
