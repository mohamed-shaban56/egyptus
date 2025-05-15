import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class AboutUsDefine3 extends StatelessWidget {
  const AboutUsDefine3({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Color(0xffEBD778), borderRadius: BorderRadius.circular(20)),
      child: Column(
        children: [
          Text('Exclusive informations ',
              style: AppStyles.poppinsSemiBold14
                  .copyWith(color: Constant.mainColor)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Text(
              'At Egypt, we also bring a piece of Egypt to you through our exclusive Services, keeping your memories alive',
              style: AppStyles.poppinsRegular14
                  .copyWith(color: Constant.mainColor),
            ),
          ),
        ],
      ),
    );
  }
}
