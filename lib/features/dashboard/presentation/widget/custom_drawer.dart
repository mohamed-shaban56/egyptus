// import 'package:egyptus/core/utliz/app_styls.dart';
// import 'package:egyptus/core/utliz/constant.dart';
// import 'package:egyptus/core/utliz/user_info.dart';
// import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_cubit.dart';
// import 'package:egyptus/features/dashboard/presentation/widget/custom_drawer_header.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class CustomDrawer extends StatelessWidget {
//   const CustomDrawer({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.all(0),
//         children: [
//           CustomDrawerHeader(),
//           GestureDetector(
//             onTap: () {
//               // String token = '';
//               // var userInfo = UserInfo.getUserInfo();
//               // if (userInfo != null) {
//               //   token = userInfo['token'];
//               // }

//               BlocProvider.of<GetBookedDataCubit>(context)
//                   .getEvent(token: getadminToken());
//             },
//             child: ListTile(
//               leading: Icon(Icons.calendar_month),
//               title: Text(
//                 'Event',
//                 style: AppStyles.poppinsSemiBold16
//                     .copyWith(color: Constant.mainColor),
//               ),
//             ),
//           ),
//           Divider(),
//           GestureDetector(
//             onTap: () {
//               // String token = '';
//               // var userInfo = UserInfo.getUserInfo();
//               // if (userInfo != null) {
//               //   token = userInfo['token'];
//               // }

//               BlocProvider.of<GetBookedDataCubit>(context)
//                   .getGuide(token: getadminToken());
//             },
//             child: ListTile(
//               leading: Icon(Icons.person),
//               title: Text(
//                 'Guide',
//                 style: AppStyles.poppinsSemiBold16
//                     .copyWith(color: Constant.mainColor),
//               ),
//             ),
//           ),
//           Divider(),
//           GestureDetector(
//             onTap: () {},
//             child: ListTile(
//               leading: Icon(Icons.bus_alert),
//               title: Text(
//                 'Transportation',
//                 style: AppStyles.poppinsSemiBold16
//                     .copyWith(color: Constant.mainColor),
//               ),
//             ),
//           ),
//           Divider(),
//         ],
//       ),
//     );
//   }
// }
