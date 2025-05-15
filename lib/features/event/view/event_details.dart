import 'dart:ui';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:flutter/material.dart';
import 'widgets/event_description.dart';
import 'widgets/event_details_button.dart';
import 'widgets/event_details_location_and_date.dart';
import 'widgets/event_name_widget.dart';

class EventDetails extends StatelessWidget {
  const EventDetails({super.key, required this.eventModel});
  final EventModel eventModel;
  @override
  Widget build(BuildContext context) {
    DateTime eventDate = DateTime.parse(eventModel.date);
    DateTime currentDate = DateTime.now();
    return Scaffold(
      body: Column(
        children: [
          Expanded(
              child: Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: NetworkImage(
                        "https://egyptos.runasp.net/${eventModel.insideImage}")),
                borderRadius: BorderRadius.circular(24)),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          color: Colors.white,
                        )),
                  ),
                  SizedBox(
                    height: 50,
                  ),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Text(
                        eventModel.name,
                        style: AppStyles.poppinsMedum20
                            .copyWith(color: Colors.white),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )),
          Expanded(
              child: Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  SizedBox(
                    height: 30,
                  ),
                  EventNameWidget(name: eventModel.name, price: 22),
                  SizedBox(
                    height: 10,
                  ),
                  EventDescription(
                    description: eventModel.desc,
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  EventDetailsLocationAndDate(
                    location: eventModel.location,
                    date: eventModel.date,
                  ),
                  Spacer(),
                  currentDate.isBefore(eventDate)
                      ? EventDetailsButton(
                          id: eventModel.id,
                        )
                      : Text(
                          'you cant book this event',
                          style:
                              AppStyles.poppinsMedum20.copyWith(fontSize: 18),
                        ),
                  SizedBox(
                    height: 20,
                  )
                ],
              ),
            ),
          ))
        ],
      ),
    );
  }
}
