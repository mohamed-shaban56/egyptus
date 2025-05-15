import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showMessege(
    BuildContext context, Color color,
    {required String messege}) {
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(messege),
      backgroundColor: color,
    ),
  );
}
