import 'package:flutter/material.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showMessegeForUser(
    {required BuildContext context,
    required Color color,
    required String messege}) {
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(messege),
      backgroundColor: color,
    ),
  );
}
