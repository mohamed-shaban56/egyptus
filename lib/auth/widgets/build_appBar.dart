import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

AppBar buildAppBar(BuildContext context, {required String title}) {
  return AppBar(
    backgroundColor: Color(0xFF020032),
    title: Text(title,
        style: AppStyles.poppinsSemiBold32.copyWith(color: Color(0xffEBD778))),
    centerTitle: true,
  );
}
// Style.inknutAntiquaFont,
