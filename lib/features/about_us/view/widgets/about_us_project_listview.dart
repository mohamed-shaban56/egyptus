import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class AboutUsProjectListview extends StatelessWidget {
  AboutUsProjectListview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xffEBD778), borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.only(top: 10, left: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                'We are Egyptos, a leading Egyptian company specializing in providing integrated services for tourists.',
                style: AppStyles.poppinsBold10
                    .copyWith(color: Constant.mainColor, fontSize: 13)),
            SizedBox(
              height: 14,
            ),
            Text(
              'We provide our clients with:',
              style: AppStyles.poppinsBold10.copyWith(
                color: Constant.mainColor,
                fontSize: 13,
              ),
            ),
            ListTile(
              leading: Text(
                '🏨',
                style: TextStyle(fontSize: 25),
              ),
              title: Text(
                'Hotel bookings of various categories to suit all budgets and preferences.',
                style: AppStyles.interRegular10
                    .copyWith(color: Constant.mainColor, fontSize: 13),
              ),
            ),
            ListTile(
              leading: Text(
                '✈️',
                style: TextStyle(fontSize: 25),
              ),
              title: Text(
                'Private and comfortable transportation across all tourist cities in Egypt',
                style: AppStyles.interRegular10
                    .copyWith(color: Constant.mainColor, fontSize: 13),
              ),
            ),
            ListTile(
              leading: Text(
                '👨‍🏫',
                style: TextStyle(fontSize: 25),
              ),
              title: Text(
                'Professional tour guides who speak multiple languages and passionately share Egypt’s rich history',
                style: AppStyles.interRegular10
                    .copyWith(color: Constant.mainColor, fontSize: 13),
              ),
            ),
            ListTile(
              leading: Text(
                '🏜️',
                style: TextStyle(fontSize: 25),
              ),
              title: Text(
                ' Accurate and updated information about archaeological sites, museums, and cultural landmarks.',
                style: AppStyles.interRegular10
                    .copyWith(color: Constant.mainColor, fontSize: 13),
              ),
            )
          ],
        ),
      ),
    );
  }
}
