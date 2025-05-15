import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/event/view/widgets/event_page_header.dart';
import 'package:egyptus/features/event/view/widgets/event_page_search.dart';
import 'package:flutter/material.dart';

class EventPageSection1 extends StatelessWidget {
  const EventPageSection1({
    super.key,
    required this.height,
  });

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height / 2.3,
      color: Constant.mainColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 20,
            ),
            IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Color(0xffD99ACC),
                )),
            SizedBox(
              height: 10,
            ),
            EventPageHeader(),
            SizedBox(
              height: 30,
            ),
            EventPageSearch(),
            SizedBox(
              height: 10,
            ),
            Text(
              'Upcoming Events',
              style:
                  AppStyles.poppinsMedum20.copyWith(color: Color(0xffD99ACC)),
            )
          ],
        ),
      ),
    );
  }
}
