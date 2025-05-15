import 'package:egyptus/core/utliz/app_styls.dart';

import 'package:flutter/material.dart';

import 'widgets/trip_background.dart';
import 'widgets/tripe_category_listview.dart';

class TripsPage extends StatelessWidget {
  const TripsPage({super.key});
  static const id = 'TripsPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TripsBackground(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Recommended',
                    style: AppStyles.poppinsBold16
                        .copyWith(color: Color(0xff020032), fontSize: 18),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  TripeCategoryListview(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
