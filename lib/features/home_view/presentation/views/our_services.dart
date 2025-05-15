import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';

import 'package:egyptus/features/home_view/presentation/widgets/home_image_list.dart';
import 'package:egyptus/features/home_view/presentation/widgets/our_services_item.dart';
import 'package:flutter/material.dart';

class OurServices extends StatelessWidget {
  const OurServices({super.key});
  static String id = 'OurServices';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Constant.mainColor,
            )),
      ),
      body: Column(
        children: [
          Image.asset(ImageAssets.ourservicesHeader),
          SizedBox(
            height: 40,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                OurServicesItem(
                  ourServicesModel: ourServicesList[0],
                  id: 0,
                ),
                SizedBox(
                  height: 20,
                ),
                OurServicesItem(
                  ourServicesModel: ourServicesList[1],
                  id: 1,
                ),
                SizedBox(
                  height: 20,
                ),
                OurServicesItem(
                  ourServicesModel: ourServicesList[2],
                  id: 2,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
