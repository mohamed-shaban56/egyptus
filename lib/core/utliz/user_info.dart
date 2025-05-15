import 'dart:developer';

import 'package:egyptus/core/utliz/constant.dart';
import 'package:hive_flutter/hive_flutter.dart';

class UserInfo {
  static Box box = Hive.box(Constant.boxName);

  static Map<String, dynamic> getUserInfo() {
    if (box.isNotEmpty) {
      var row = box.values.last;
      log('hive length ${box.get(box.length - 1)}');
      var data = Map<String, dynamic>.from(row);
      return data;
    }
    return {
      'token': 'the token is expired',
    };
  }
}
