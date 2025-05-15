import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:egyptus/features/event/view/widgets/event_page_item_container.dart';
import 'package:flutter/material.dart';

class PastEventListviewItem extends StatelessWidget {
  const PastEventListviewItem({super.key, required this.eventModel});
  final EventModel eventModel;
  @override
  Widget build(BuildContext context) {
    return EventPageItemContainer(eventModel: eventModel);
  }
}
