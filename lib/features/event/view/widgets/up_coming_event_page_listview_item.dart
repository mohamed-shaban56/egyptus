import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:egyptus/features/event/view/widgets/event_date_and_location.dart';
import 'package:flutter/material.dart';

import 'event_page_item_container.dart';

class UpComingEventPageListviewItem extends StatelessWidget {
  const UpComingEventPageListviewItem({super.key, required this.eventModel});
  final EventModel eventModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EventPageItemContainer(
          eventModel: eventModel,
        ),
        SizedBox(
          height: 10,
        ),
        EventDateAndLocation(
          eventModel: eventModel,
        )
      ],
    );
  }
}
