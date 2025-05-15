import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class customElevatedButton extends StatelessWidget {
  const customElevatedButton(
      {super.key,
      required this.onPressed,
      required this.title,
      required this.width,
      this.isAuthPage = false});
  final String title;
  final double width;
  final Function()? onPressed;
  final bool isAuthPage;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          fixedSize: Size(width, 43),
          backgroundColor: Color(0xFFEBD778),
        ),
        onPressed: onPressed,
        child: Text(title,
            style: AppStyles.poppinsSemiBold24
                .copyWith(color: Constant.mainColor, fontSize: 22)));
  }
}
//  isAuthPage
//               ? GoogleFonts.inknutAntiqua(
//                   fontSize: 16, color: Color(0xff020032))
//               : GoogleFonts.inknutAntiqua(
//                   fontSize: 22, color: Color(0xff020032)),
