import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:egyptus/features/event/view/event_details.dart';
import 'package:flutter/material.dart';

class EventPageItemContainer extends StatelessWidget {
  const EventPageItemContainer({super.key, required this.eventModel});
  final EventModel eventModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => EventDetails(
                        eventModel: eventModel,
                      )));
        },
        child: Container(
          height: 179,
          width: 203,
          decoration: BoxDecoration(
              border: Border.all(width: 4, color: Colors.white),
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      'https://egyptos.runasp.net/${eventModel.image}'))),
        ));
  }
}
// Container(
//         width: 203,
//         height: 179,
//         decoration: BoxDecoration(
//             image: DecorationImage(
//                 image: NetworkImage(
//                     "https://egyptos.runasp.net/EventImages/Ismailia/1.webp")),
//             borderRadius: BorderRadius.circular(16)),
//       ),
