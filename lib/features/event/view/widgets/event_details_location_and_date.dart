import 'package:egyptus/features/event/view/widgets/event_name_widget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

import '../../../../core/utliz/app_styls.dart';

class EventDetailsLocationAndDate extends StatelessWidget {
  const EventDetailsLocationAndDate(
      {super.key, required this.location, required this.date});
  final String location;
  final String date;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Icon(FontAwesomeIcons.locationDot),
            SizedBox(
              width: 10,
            ),
            Text(clipeventTitle(name: location),
                style: AppStyles.poppinsRegular14.copyWith(fontSize: 18)),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Icon(FontAwesomeIcons.calendar),
            SizedBox(
              width: 10,
            ),
            Text(
              date.substring(0, 10),
              style: AppStyles.poppinsRegular14.copyWith(fontSize: 18),
            ),
          ],
        )
      ],
    );
  }
}
