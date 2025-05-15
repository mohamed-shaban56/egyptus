import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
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
        Text(
          clipName(musumModel.name, musumModel.name.length),
          style: AppStyles.poppinsSemiBold24.copyWith(color: Colors.white),
        ),
        SizedBox(
          height: 10,
        ),
        Wrap(
          children: [
            Text(
              maxLines: 3,
              musumModel.description,
              style: AppStyles.poppinsBold16.copyWith(color: Color(0xffE6D99A)),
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
                  image: DecorationImage(
                      image: AssetImage(
                    ImageAssets.locationImage,
                  )),
                  border: Border.all(
                    width: 2,
                    color: Color(0xffE6D99A),
                  ),
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
          title: Text(
            'Location',
            style: AppStyles.poppinsSemiBold24
                .copyWith(color: Colors.white, height: 1),
          ),
          subtitle: Text(
            'Lorem ipsum dolor. ',
            style: AppStyles.poppinsBold16.copyWith(
                fontWeight: FontWeight.w500,
                color: Color(0xffE6D99A),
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
