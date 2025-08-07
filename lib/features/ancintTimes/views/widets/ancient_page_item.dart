import 'package:egyptus/core/style.dart';

import 'package:egyptus/features/ancintTimes/data/model/ancient_time_model.dart';
import 'package:egyptus/features/ancintTimes/views/widets/ancint_page_item_image.dart';
import 'package:egyptus/features/ancintTimes/views/widets/king_description.dart';
import 'package:egyptus/features/ancintTimes/views/widets/info_About_this_area.dart';
import 'package:egyptus/features/ancintTimes/views/widets/read_more_page.dart';
import 'package:flutter/material.dart';

class AnicentPageItem extends StatelessWidget {
  const AnicentPageItem({super.key, required this.ancientTimeData});
  final AncientTimeModel ancientTimeData;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 353,
      height: 485,
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnicientPageItemImage(
                height: 143,
                width: 116,
                image: ancientTimeData.image,
              ),
              Spacer(),
              RotatedBox(
                quarterTurns: 7,
                child: Text(
                  'History',
                  style: Style.inknutAntiquaFont
                      .copyWith(fontSize: 45, color: Colors.white),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 110,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: periodOfArea(
                  period: ancientTimeData.timeOfMangement,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              SizedBox(
                width: 200,
                child: Divider(
                  indent: 10,
                  endIndent: 10,
                  thickness: 2,
                  color: Colors.white,
                ),
              ),
              Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                    'Duration : ',
                    style: Style.inknutAntiquaFont
                        .copyWith(fontSize: 18, color: Colors.white),
                  ),
                  Text(
                    getDifferentBetweenDate(ancientTimeData.timeOfMangement)
                        .toString(),
                    style: Style.inknutAntiquaFont
                        .copyWith(fontSize: 18, color: Colors.white),
                  ),
                ],
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                width: 200,
                child: Divider(
                  indent: 10,
                  endIndent: 10,
                  thickness: 2,
                  color: Colors.white,
                ),
              ),
              Spacer(),
              infoAboutThisArea(
                description: ancientTimeData.desc,
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Text(
                    'Read more',
                    style: Style.inknutAntiquaFont14,
                  ),
                  IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ReadMorePage(
                                      desc: ancientTimeData.desc,
                                      image: ancientTimeData.image,
                                      title: ancientTimeData.title,
                                    )));
                      },
                      icon: Icon(
                        Icons.chevron_right,
                        size: 30,
                        color: Color(0xffEBD778),
                      ))
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}

int getDifferentBetweenDate(String date) {
  final regex = RegExp(r'\d+');
  final matches =
      regex.allMatches(date).map((m) => int.parse(m.group(0)!)).toList();

  if (matches.length == 2) {
    int year1 = matches[0];
    int year2 = matches[1];
    int difference = (year1 - year2).abs();
    return difference;
  }
  return 5;
}
