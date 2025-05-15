import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class CustomContainerArtificats extends StatelessWidget {
  const CustomContainerArtificats({
    super.key,
    required this.title,
    required this.color,
    required this.nameOfButton,
    required this.fontColor,
    this.flage = false,
    this.onTap,
  });
  final String title;
  final Color color;
  final Color fontColor;
  final Function()? onTap;
  final bool flage;
  final String nameOfButton;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 38,
        width: 156,
        decoration: BoxDecoration(
            color: color,
            border: flage
                ? Border.all(
                    width: 2,
                    color: nameOfButton == 'sunking'
                        ? Constant.mainColor
                        : Color(0xffEBD778))
                : Border.all(width: 0, color: Colors.white),
            borderRadius: BorderRadius.circular(10)),
        child: Center(
            child: Text(
          title,
          style: AppStyles.poppinsMedum20.copyWith(color: fontColor),
        )),
      ),
    );
  }
}
