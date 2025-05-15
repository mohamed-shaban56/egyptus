import 'dart:developer';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/user_info.dart';

import 'package:egyptus/features/guide/presention/manger/cubit/book_guide_cubit.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/book_guide_state.dart';
import 'package:egyptus/features/guide/presention/view/widget/guide_booking_textfild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EveryGuideDetailsBooking extends StatefulWidget {
  const EveryGuideDetailsBooking({
    super.key,
    required this.id,
  });
  final num id;
  @override
  State<EveryGuideDetailsBooking> createState() =>
      _EveryGuideDetailsBookingState();
}

class _EveryGuideDetailsBookingState extends State<EveryGuideDetailsBooking> {
  String? startData;

  String? endDate;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Spacer(),
        GestureDetector(
          onTap: () {
            showDialog(
                context: context,
                builder: (context) => AlertDialog(
                      content: Form(
                        key: formKey,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GuideBookingTextfild(
                                onSaved: (data) {
                                  setState(() {
                                    startData = data;
                                  });
                                },
                                hinttext: 'startBooking',
                                id: 1,
                                controller: startDateController,
                              ),
                              GuideBookingTextfild(
                                onSaved: (data) {
                                  setState(() {
                                    endDate = data;
                                  });
                                },
                                hinttext: 'endBooking',
                                id: 2,
                                controller: endDateController,
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              BlocListener<BookGuideCubit, BookGuideState>(
                                listener: (context, state) {
                                  if (state is BookGuideStateFailure) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text(state.error)));
                                    log(state.error);
                                  } else if (state is BookGuideStateSuccess) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content:
                                                Text('success to book guide')));
                                  }
                                },
                                child: TextButton(
                                    onPressed: () async {
                                      String token = '';
                                      Map<String, dynamic> userInfo =
                                          UserInfo.getUserInfo();

                                      token = userInfo['token'];

                                      if (formKey.currentState!.validate()) {
                                        formKey.currentState!.save();
                                        BlocProvider.of<BookGuideCubit>(context)
                                            .sendbookGuid(data: {
                                          "startData": startDateController.text,
                                          "endData": endDateController.text,
                                          "id": widget.id.toInt(),
                                        }, token: token);
                                      }
                                    },
                                    child: Text(
                                      'send',
                                      style: AppStyles.poppinsMedum20
                                          .copyWith(color: Colors.black),
                                    )),
                              )
                            ],
                          ),
                        ),
                      ),
                    ));
          },
          child: Container(
            width: 103,
            decoration: BoxDecoration(
                color: Color(0xffEBD778),
                borderRadius: BorderRadius.circular(23)),
            child: Center(
              child: Text(
                'Book',
                style: AppStyles.poppinsBold16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
