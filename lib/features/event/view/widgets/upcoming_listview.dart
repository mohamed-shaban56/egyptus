import 'package:egyptus/features/event/view/widgets/upcoming_event_list_view.dart';
import 'package:flutter/material.dart';

class UpComingListView extends StatelessWidget {
  const UpComingListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.sizeOf(context).height * 0.36,
      left: 0,
      right: 0,
      child: SizedBox(
          height: 320,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: UpComingEventListView(),
          )),
    );
  }
}
