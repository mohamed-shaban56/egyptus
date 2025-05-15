import 'package:egyptus/core/style.dart';
import 'package:flutter/material.dart';

class CustomOutlineButtom extends StatelessWidget {
  const CustomOutlineButtom(
      {super.key, required this.title, required this.width, this.ontap});
  final VoidCallback? ontap;
  final String title;
  final double width;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        style: OutlinedButton.styleFrom(
            fixedSize: Size(width, 43),
            side: BorderSide(color: Color(0xFFEBD778)),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30))),
        onPressed: ontap,
        child: Text(
          title,
          style: Style.inknutAntiquaFont.copyWith(fontSize: 22),
        ));
  }
}
