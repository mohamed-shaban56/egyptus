import 'package:flutter/material.dart';

class TransportitionCategoryDetailsModel {
  final String title;
  final String image;
  final String capacity;
  final String amount;
  final String price;
  final String des;
  final String vehicalType;
  final Color color;
  TransportitionCategoryDetailsModel(
      {required this.amount,
      required this.capacity,
      required this.color,
      required this.des,
      required this.vehicalType,
      required this.image,
      required this.price,
      required this.title});
}
