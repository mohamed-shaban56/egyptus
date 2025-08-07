import 'package:flutter/material.dart';

BoxDecoration buildBoxDecorationMethod() {
  return BoxDecoration(
      borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(7), bottomRight: Radius.circular(7)),
      gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xff020032),
            Color(0xff020032),
            Color(0xff000000),
          ]));
}
