import 'dart:developer';

import 'package:egyptus/core/show_messege.dart';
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
          showMessegeForUser(
            context: context,
            color: Colors.red,
            messege: state.error,
          );
        } else if (state is BookEventStateSuccess) {
          showMessegeForUser(
              context: context,
              color: Colors.green,
              messege: 'You have successfully booked the event');
        }
      },
      child: GestureDetector(
        onTap: () async {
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
