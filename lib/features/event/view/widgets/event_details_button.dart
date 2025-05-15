import 'dart:developer';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:egyptus/features/event/manger/book_event_cubit.dart';
import 'package:egyptus/features/event/manger/book_event_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventDetailsButton extends StatelessWidget {
  const EventDetailsButton({
    super.key,
    required this.id,
  });
  final num id;
  @override
  Widget build(BuildContext context) {
    return BlocListener<BookEventCubit, BookEventState>(
      listener: (context, state) {
        if (state is BookEventStateFauilure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.error)));
          log('id is $id  and error is ${state.error}');
        } else if (state is BookEventStateSuccess) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('success to book event')));
        }
      },
      child: GestureDetector(
        onTap: () async {
          // Get.dialog(AlertDialog(
          //   title: Text('payment'),
          // ));
          // showModalBottomSheet(
          //   context: context,
          //   builder: (context) => Container(
          //       height: 190,
          //       width: double.infinity,
          //       decoration: BoxDecoration(
          //         color: Colors.white,
          //         borderRadius: BorderRadius.circular(15),
          //       ),
          //       child: Column(
          //         children: [
          //           SizedBox(
          //             height: 30,
          //           ),
          //           Text(
          //             'Pay with Paymob',
          //             style: AppStyles.poppinsSemiBold24,
          //           ),
          //           SizedBox(
          //             height: 20,
          //           ),
          //           Container(
          //             height: 65,
          //             width: 170,
          //             decoration: BoxDecoration(
          //                 border: Border.all(),
          //                 borderRadius: BorderRadius.circular(16),
          //                 image: DecorationImage(
          //                     fit: BoxFit.cover,
          //                     image: AssetImage(ImageAssets.paymobImage))),
          //           )
          //         ],
          //       )),
          // );

          String token = '';
          Map<String, dynamic> userInfo = UserInfo.getUserInfo();

          token = userInfo['token'];

          log('token is ========================================$token');
          BlocProvider.of<BookEventCubit>(context)
              .sentDatatoService(id: id.toInt(), token: token);
        },
        child: Container(
          width: 180,
          decoration: BoxDecoration(
              color: Constant.mainColor,
              borderRadius: BorderRadius.circular(16)),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                'Book Ticket',
                style: AppStyles.poppinsMedum20
                    .copyWith(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
