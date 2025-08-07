import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/view/widget/museum_page_info_favorite.dart';
import 'package:egyptus/features/musuim/view/widget/musum_page_info_location.dart';
import 'package:flutter/material.dart';

class MusuemPageInfo extends StatelessWidget {
  const MusuemPageInfo({super.key, required this.musumModel});
  final MusumModel musumModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          clipText(
            name: musumModel.name,
          ),
          style: AppStyles.poppinsBold10.copyWith(fontSize: 12),
        ),
        SizedBox(
          height: 15,
        ),
        MuseumPageInfoLocation(
          location: musumModel.appAddress,
        ),
        SizedBox(
          height: 15,
        ),
        Text(
          ' The museum is open :',
          style: AppStyles.poppinsRegular10.copyWith(height: 1),
        ),
        SizedBox(
            height: 20, child: MuseumPageInfoFavorite(musumModel: musumModel))
      ],
    );
  }
}

String clipText({required String name}) {
  List<String> words = name.trim().split(" ");
  if (words.length <= 3) {
    return words.join(" ");
  } else {
    return words.sublist(0, 3).join(" ");
  }
}
