import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/transportaion/data/models/transportition_category_details_model.dart';
import 'package:flutter/material.dart';

class Temp {
  final String title;
  Temp({required this.title});
  List<TransportitionCategoryDetailsModel> getApproprateData() {
    if (title == 'Cars') {
      return carsData;
    } else if (title == 'Biscycle') {
      return bicycleData;
    } else {
      return scoterleData;
    }
  }
}

final List<TransportitionCategoryDetailsModel> carsData = [
  TransportitionCategoryDetailsModel(
      amount: '2',
      capacity: '2 person',
      color: Colors.red,
      des: 'luxury sports sedan with high performance',
      vehicalType: 'BMW M5 ',
      image: ImageAssets.insideCategoryCar,
      price: r'$50',
      title: 'cars'),
  TransportitionCategoryDetailsModel(
      amount: '3',
      capacity: '2 person',
      color: Colors.red,
      des: 'luxury sports sedan with high performance',
      vehicalType: 'BMW M5 ',
      image: ImageAssets.insideCategoryCar,
      price: r'$70',
      title: 'cars'),
  TransportitionCategoryDetailsModel(
      amount: '1',
      capacity: '3 person',
      color: Colors.red,
      des: 'luxury sports sedan with high performance',
      vehicalType: 'BMW M5 ',
      image: ImageAssets.insideCategoryCar,
      price: r'$90',
      title: 'cars'),
];
///////////////////////////////////////////////
final List<TransportitionCategoryDetailsModel> bicycleData = [
  TransportitionCategoryDetailsModel(
      amount: '2',
      capacity: '1 person',
      color: Colors.green,
      des: 'luxury sports sedan with high performance',
      vehicalType: 'Bicycle',
      image: ImageAssets.bicycle,
      price: r'$50',
      title: 'Bicycle'),
  TransportitionCategoryDetailsModel(
      amount: '3',
      capacity: '2 person',
      color: Colors.green,
      des: 'luxury sports sedan with high performance',
      vehicalType: 'Bicycle',
      image: ImageAssets.bicycle,
      price: r'$70',
      title: 'Bicycle'),
  TransportitionCategoryDetailsModel(
      amount: '1',
      capacity: '3 person',
      color: Colors.green,
      des: 'luxury sports sedan with high performance',
      vehicalType: 'Bicycle ',
      image: ImageAssets.bicycle,
      price: r'$90',
      title: 'Bicycle'),
];
/////////////////////////////////////////////////////////////
final List<TransportitionCategoryDetailsModel> scoterleData = [
  TransportitionCategoryDetailsModel(
      amount: '2',
      capacity: '2 person',
      color: Color(0xffE7BB37),
      des: 'luxury sports sedan with high performance',
      vehicalType: 'Vespa GTS',
      image: ImageAssets.scotar,
      price: r'$50',
      title: 'scoter'),
  TransportitionCategoryDetailsModel(
      amount: '3',
      capacity: '2 person',
      color: Color(0xffE7BB37),
      des: 'luxury sports sedan with high performance',
      vehicalType: 'Vespa GTS',
      image: ImageAssets.scotar,
      price: r'$70',
      title: 'scoter'),
  TransportitionCategoryDetailsModel(
      amount: '1',
      capacity: '3 person',
      color: Color(0xffE7BB37),
      des: 'luxury sports sedan with high performance',
      vehicalType: 'Vespa GTS',
      image: ImageAssets.scotar,
      price: r'$90',
      title: 'scoter'),
];
