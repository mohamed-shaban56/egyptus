import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:flutter/material.dart';

class ArtificatsDetailsBodyData extends StatelessWidget {
  const ArtificatsDetailsBodyData({super.key, required this.artificatsModel});
  final ArtificatsModel artificatsModel;

  @override
  Widget build(BuildContext context) {
    final List<WorkingData> workingData = [
      artificatsModel.day1,
      artificatsModel.day2,
      artificatsModel.day3,
      artificatsModel.day4,
      artificatsModel.day5,
      artificatsModel.day6,
      artificatsModel.day7
    ];
    return SliverList.builder(
        itemCount: workingData.length,
        itemBuilder: (context, index) => ListTile(
              leading: Icon(
                Icons.alarm,
                color: Color(0xff7C775B),
                size: 25,
              ),
              title: Text(
                " ${workingData[index].day.substring(0, 3)} ${workingData[index].startDate.substring(0, 5)} am - ${workingData[index].endDate.substring(0, 5)} pm",
                style: AppStyles.poppinsRegular16
                    .copyWith(color: Color(0xff7C775B)),
              ),
            ));
  }
}
//
