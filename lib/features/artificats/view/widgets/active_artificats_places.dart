import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:flutter/material.dart';

import 'custon_view_button.dart';

class ActiveArtificatsPlaces extends StatelessWidget {
  const ActiveArtificatsPlaces({super.key, required this.artificatsModel});
  final ArtificatsModel artificatsModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 262,
      width: 200,
      decoration: BoxDecoration(
          border: Border.all(color: Constant.mainColor, width: 3),
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                  "https://egyptos.runasp.net/${artificatsModel.image}")),
          borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacer(),
            Text(
              clipName(artificatsModel.name, artificatsModel.name.length),
              style: AppStyles.cairoBold20,
            ),
            SizedBox(
              height: 10,
            ),
            CustomViewButton(
              artificatsModel: artificatsModel,
            ),
          ],
        ),
      ),
    );
  }
}

clipName(String name, int length) {
  String result = length >= 14 ? name.substring(0, 14) : name;
  return result;
}
