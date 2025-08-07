import 'package:egyptus/core/show_messege.dart';
import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
// import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/book_transportation_cubit.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/book_transportation_state.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/build_text_form_filed.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class TransportitionCategoryDetailsBookNow extends StatefulWidget {
  const TransportitionCategoryDetailsBookNow({
    super.key,
    required this.id,
  });
  final num id;
  @override
  State<TransportitionCategoryDetailsBookNow> createState() =>
      _TransportitionCategoryDetailsBookNowState();
}

class _TransportitionCategoryDetailsBookNowState
    extends State<TransportitionCategoryDetailsBookNow> {
  TextEditingController startdateController = TextEditingController();

  TextEditingController endDateController = TextEditingController();

  TextEditingController destenationController = TextEditingController();
  String token = '';
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GlobalKey<FormState> formKey = GlobalKey();
        showDialog(
            context: context,
            builder: (context) => AlertDialog(
                  content: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        BuildTextformFild(
                          controller: destenationController,
                          id: 3,
                          title: 'Destination',
                        ),
                        BuildTextformFild(
                          controller: startdateController,
                          id: 1,
                          title: 'Start Date',
                        ),
                        BuildTextformFild(
                          controller: endDateController,
                          id: 2,
                          title: 'End Date',
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text(
                              'Cancel',
                              style: AppStyles.poppinsBold16,
                            )),
                        SizedBox(
                          width: 10,
                        ),
                        BlocListener<BookTransportationCubit,
                            BookTransportationState>(
                          listener: (context, state) {
                            if (state is BookTransportationSuccess) {
                              showMessegeForUser(
                                context: context,
                                color: Colors.green,
                                messege:
                                    'You have successfully booked the transportation',
                              );
                            } else if (state is BookTransportationFailure) {
                              showMessegeForUser(
                                  context: context,
                                  color: Colors.red,
                                  messege: 'You failed to book transportation');
                            }
                          },
                          child: TextButton(
                              onPressed: () async {
                                if (formKey.currentState!.validate()) {
                                  formKey.currentState!.save();

                                  Map<String, dynamic>? userInfo =
                                      UserInfo.getUserInfo();

                                  token = userInfo['token'];

                                  Map<String, dynamic> body = {
                                    "start": startdateController.text,
                                    "end": endDateController.text,
                                    "location": destenationController.text,
                                    "privateTransportId": widget.id.toInt()
                                  };
                                  BlocProvider.of<BookTransportationCubit>(
                                          context)
                                      .sendDataToServices(
                                          token: token, bodyData: body);
                                }
                              },
                              child: Text(
                                'Ok',
                                style: AppStyles.poppinsBold16,
                              )),
                        ),
                      ],
                    )
                  ],
                ));
      },
      child: Container(
        height: 30,
        width: 113,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(4)),
        child: Center(
          child: Text(
            'Book now',
            style: GoogleFonts.inter(
                fontWeight: FontWeight.w800,
                fontSize: 15,
                color: Constant.mainColor),
          ),
        ),
      ),
    );
  }
}
