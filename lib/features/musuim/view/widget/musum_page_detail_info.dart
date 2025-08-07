import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/view/widget/musum_page_location.dart';
import 'package:flutter/material.dart';

class MusumPageDetailInfo extends StatelessWidget {
  const MusumPageDetailInfo({super.key, required this.musumModel});
  final MusumModel musumModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          child: Text(
            clipName(musumModel.name, musumModel.name.length),
            style:
                AppStyles.poppinsSemiBold24.copyWith(color: Constant.mainColor),
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Wrap(
          children: [
            Opacity(
              opacity: .6,
              child: Text(
                maxLines: 3,
                musumModel.description,
                style:
                    AppStyles.poppinsBold16.copyWith(color: Constant.mainColor),
              ),
            )
          ],
        ),
        SizedBox(
          height: 20,
        ),
        ListTile(
          leading: GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => MusumPageLocation(
                          lat: musumModel.lat, long: musumModel.long)));
            },
            child: Container(
              height: 56,
              width: 60,
              decoration: BoxDecoration(
                  border: Border.all(
                    width: 2,
                    color: Constant.mainColor,
                  ),
                  borderRadius: BorderRadius.circular(8)),
              child: Center(
                child: Icon(
                  Icons.search,
                  size: 30,
                  color: Constant.mainColor,
                ),
              ),
            ),
          ),
          title: Text(
            'Location',
            style: AppStyles.poppinsSemiBold24
                .copyWith(color: Constant.mainColor, height: 1),
          ),
          subtitle: Text(
            musumModel.appAddress,
            style: AppStyles.poppinsBold16.copyWith(
                fontWeight: FontWeight.w500,
                color: Constant.mainColor,
                height: 1.5),
          ),
        )
      ],
    );
  }
}

String clipName(String name, int length) {
  String resault = length >= 40 ? name.substring(0, 37) : name;
  return resault;
}
