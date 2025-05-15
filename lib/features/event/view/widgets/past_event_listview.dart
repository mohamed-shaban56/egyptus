import 'package:egyptus/features/event/data/cubit/event_cubit.dart';
import 'package:egyptus/features/event/data/cubit/event_state.dart';
import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:egyptus/features/event/view/widgets/past_event_listview_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PastEventListview extends StatefulWidget {
  const PastEventListview({super.key});

  @override
  State<PastEventListview> createState() => _PastEventListviewState();
}

class _PastEventListviewState extends State<PastEventListview> {
  List<EventModel> pastEvent = [];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EventCubit, EventState>(
      listener: (context, state) {
        if (State is EventstateFailure) {}
      },
      builder: (context, state) {
        if (state is EventstateSucced) {
          pastEvent = state.eventData.where((e) {
            DateTime todatDate = DateTime.now();
            DateTime eventDate = DateTime.parse(e.date);
            return eventDate.isBefore(todatDate);
          }).toList();
          return SizedBox(
            height: 185,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: pastEvent.length,
                itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: PastEventListviewItem(
                      eventModel: pastEvent[index],
                    ))),
          );
        }
        return Center(
          child: CircularProgressIndicator(),
        );
      },
    );
  }
}
