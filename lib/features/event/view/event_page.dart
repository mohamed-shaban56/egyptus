import 'package:egyptus/features/event/data/cubit/event_cubit.dart';
import 'package:egyptus/features/event/view/widgets/event_page_section1.dart';
import 'package:egyptus/features/event/view/widgets/upcoming_listview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/event_page_section2.dart';

class EventPage extends StatefulWidget {
  const EventPage({super.key});
  static const id = 'EventPage';

  @override
  State<EventPage> createState() => _EventPageState();
}

// class _EventPageState extends State<EventPage> {
//   @override
//   Widget build(BuildContext context) {
//     double height = MediaQuery.sizeOf(context).height;
//     return BlocProvider(
//       create: (context) => EventCubit()..getEventData(),
//       child: Scaffold(
//         body: Stack(
//           children: [
//             SizedBox(
//               height: 600,
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     EventPageSection1(height: height),
//                     EventPageSection2()
//                   ],
//                 ),
//               ),
//             ),
//             UpComingListView(),
//           ],
//         ),
//       ),
//     );
//   }
// }
class _EventPageState extends State<EventPage> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    return BlocProvider(
      create: (context) => EventCubit()..getEventData(),
      child: Scaffold(
        resizeToAvoidBottomInset:
            false, // مهم لو انت مش عايز الشاشة تتحرك مع الكيبورد
        body: Stack(
          children: [
            SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: height, // 👈 هنا السحر
                ),
                child: IntrinsicHeight(
                  // 👈 يخلي الكولم يتمدد طبيعي
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EventPageSection1(height: height),
                      EventPageSection2(),
                    ],
                  ),
                ),
              ),
            ),
            UpComingListView(),
          ],
        ),
      ),
    );
  }
}
