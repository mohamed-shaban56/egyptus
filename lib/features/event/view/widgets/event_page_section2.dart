import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/event/view/widgets/past_event_listview.dart';
import 'package:flutter/material.dart';

class EventPageSection2 extends StatelessWidget {
  const EventPageSection2({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              Text(
                'Past Events',
                style: AppStyles.poppinsSemiBold24
                    .copyWith(fontSize: 20, color: Constant.mainColor),
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(height: 179, child: PastEventListview()),
              SizedBox(
                height: 25,
              )
            ],
          ),
        ),
      ),
    );
  }
}
