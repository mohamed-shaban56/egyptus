import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/widgets.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

import '../../data/model/event_model.dart';

class EventDateAndLocation extends StatelessWidget {
  const EventDateAndLocation({super.key, required this.eventModel});
  final EventModel eventModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              width: 5,
            ),
            Text(
              eventModel.name.substring(0, 13),
              style: AppStyles.poppinsSemiBold24
                  .copyWith(color: Constant.mainColor, fontSize: 20),
            ),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: [
            Icon(FontAwesomeIcons.locationDot),
            SizedBox(
              width: 10,
            ),
            Text(
              "${getLocationFormat(eventModel.location, eventModel.location.length)}.. ",
              style: AppStyles.poppinsSemiBold16,
            ),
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
              eventModel.date.substring(0, 10),
              style: AppStyles.poppinsSemiBold16,
            ),
          ],
        )
      ],
    );
  }

  getLocationFormat(String text, int length) {
    String formatedLocation = length >= 14 ? text.substring(0, 14) : text;
    return formatedLocation;
  }
}
