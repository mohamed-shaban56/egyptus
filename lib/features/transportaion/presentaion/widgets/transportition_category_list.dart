import 'dart:ui';

import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/transportaion/data/models/transport_category_model.dart';

final List<TransportCategoryModel> categoryData = [
  TransportCategoryModel(
      title: 'Cars',
      backgroundColor: Color(0xff020032),
      image: ImageAssets.categoryCar),
  TransportCategoryModel(
      title: 'Biscycle',
      backgroundColor: Color(0xffDF3C20),
      image: ImageAssets.bicycle),
  TransportCategoryModel(
      title: 'Scotar',
      backgroundColor: Color(0xffEBD778),
      image: ImageAssets.scotar),
];
