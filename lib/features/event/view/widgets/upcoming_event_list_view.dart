import 'dart:developer';

import 'package:egyptus/features/event/data/cubit/event_cubit.dart';
import 'package:egyptus/features/event/data/cubit/event_state.dart';
import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:egyptus/features/event/view/widgets/up_coming_event_page_listview_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpComingEventListView extends StatefulWidget {
  const UpComingEventListView({super.key});

  @override
  State<UpComingEventListView> createState() => _UpComingEventListViewState();
}

class _UpComingEventListViewState extends State<UpComingEventListView> {
  List<EventModel> upComingEvent = [];
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EventCubit, EventState>(builder: (context, state) {
      if (state is EventstateFailure) {
        // ScaffoldMessenger.of(context)
        //     .showSnackBar(SnackBar(content: Text(state.error)));
        log("error in event ${state.error}");
      } else if (state is EventstateSucced) {
        upComingEvent = state.eventData.where((e) {
          DateTime eventDate = DateTime.parse(e.date);
          DateTime todyDate = DateTime.now();
          return eventDate.isAfter(todyDate);
        }).toList();
        return SizedBox(
          height: 200,
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: upComingEvent.length,
              itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: UpComingEventPageListviewItem(
                      eventModel: upComingEvent[index],
                    ),
                  )),
        );
      }
      return Center(child: CircularProgressIndicator());
    });
  }
}
