import 'package:egyptus/features/transportaion/data/models/transport_category_model.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/transportation_category_details.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookNowTransportationCategory extends StatelessWidget {
  const BookNowTransportationCategory({
    super.key,
    required this.transportCategoryModel,
    required this.index,
  });

  final TransportCategoryModel transportCategoryModel;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 28,
          width: 97,
          color: Colors.white,
          child: Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => TransportationCategoryDetails(
                              index: index,
                            )));
              },
              child: Text(
                'Book Now',
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700, fontSize: 11),
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          child: Transform.rotate(
            angle: -1,
            child: Container(
              height: 28,
              width: 20,
              decoration: BoxDecoration(
                color: transportCategoryModel.backgroundColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(4),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 0,
          child: Container(
            height: 27,
            width: 14,
            decoration: BoxDecoration(
                color: transportCategoryModel.backgroundColor,
                borderRadius:
                    BorderRadius.only(bottomLeft: Radius.circular(20))),
          ),
        )
      ],
    );
  }
}
// }
// class BookNowTransportationCategory extends StatefulWidget {
//   const BookNowTransportationCategory({
//     super.key,
//     required this.transportCategoryModel,
//     required this.index,
//   });

//   final TransportCategoryModel transportCategoryModel;
//   final int index;

//   @override
//   State<BookNowTransportationCategory> createState() =>
//       _BookNowTransportationCategoryState();
// }

// class _BookNowTransportationCategoryState
//     extends State<BookNowTransportationCategory> {
//   int number = -1;
//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<TransportationCubit, TrasnportationState>(
//       listener: (context, state) {
//         if (state is TransportationStateSuccess) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => TransportationCategoryDetails(
//                 transportation: state.transportData,
//               ),
//             ),
//           );
//         } else if (state is TransportationStateFailure) {
//           ScaffoldMessenger.of(context)
//               .showSnackBar(SnackBar(content: Text(state.errorMessege)));
//         }
//       },
//       child: Stack(
//         children: [
//           Container(
//             height: 28,
//             width: 97,
//             color: Colors.white,
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: TextButton(
//                 onPressed: () {
//                   final cubit = BlocProvider.of<TransportationCubit>(context);

//                   // التريجر حسب الاندكس
//                   if (number == 0) {
//                     cubit.getCarData();
//                   }

//                   // else if (index == 1) {
//                   //   cubit.getBycicleData();
//                   // } else if (index == 2) {
//                   //   cubit.getScoterData();
//                   // }
//                 },
//                 child: Text(
//                   'Book Now',
//                   style: GoogleFonts.inter(
//                       fontWeight: FontWeight.w700, fontSize: 11),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             right: 0,
//             child: Transform.rotate(
//               angle: -1,
//               child: Container(
//                 height: 28,
//                 width: 20,
//                 decoration: BoxDecoration(
//                   color: widget.transportCategoryModel.backgroundColor,
//                   borderRadius: const BorderRadius.only(
//                     topLeft: Radius.circular(20),
//                     bottomLeft: Radius.circular(4),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Positioned(
//             right: 0,
//             child: Container(
//               height: 27,
//               width: 14,
//               decoration: BoxDecoration(
//                 color: widget.transportCategoryModel.backgroundColor,
//                 borderRadius:
//                     const BorderRadius.only(bottomLeft: Radius.circular(20)),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
