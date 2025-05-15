import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

AppBar buildAppBar(BuildContext context, {required String title}) {
  return AppBar(
    backgroundColor: Color(0xFF020032),
    leading: IconButton(
      color: Color(0xffEBD778),
      onPressed: () {
        Navigator.pop(context);
      },
      icon: Icon(
        Icons.arrow_back,
      ),
    ),
    title: Text('Sign Up',
        style: AppStyles.poppinsSemiBold32.copyWith(color: Color(0xffEBD778))),
    centerTitle: true,
  );
}
// Style.inknutAntiquaFont,
