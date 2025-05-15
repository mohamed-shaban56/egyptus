import 'package:egyptus/features/event/data/cubit/event_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventPageSearch extends StatelessWidget {
  const EventPageSearch({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (data) {
        BlocProvider.of<EventCubit>(context).getEventData(data);
      },
      decoration: InputDecoration(
          filled: true,
          fillColor: Color(0xff0F5980),
          prefixIcon: Icon(
            Icons.search,
            size: 24,
            color: Color(0xffD99ACC),
          ),
          hintText: 'Search for events',
          hintStyle: TextStyle(color: Color(0xffD99ACC)),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16))),
    );
  }
}
