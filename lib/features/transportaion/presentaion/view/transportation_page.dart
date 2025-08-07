import 'dart:developer';

import 'package:egyptus/core/show_messege.dart';
import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/book_transportation_cubit.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/book_transportation_state.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/transport_type_for_book.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/build_text_form_filed.dart';
// import 'package:egyptus/features/transportaion/presentaion/widgets/comment_about_our_servieces.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/book_ride_plan_text.dart';
import '../widgets/select_bottom.dart';
import '../widgets/transportation_category_listview.dart';

class TransportationPage extends StatefulWidget {
  const TransportationPage({super.key});

  static const id = "TransportationPage";

  @override
  State<TransportationPage> createState() => _TransportationPageState();
}

class _TransportationPageState extends State<TransportationPage> {
  final GlobalKey<FormState> formkey = GlobalKey();

  TextEditingController startDateController = TextEditingController();
  TextEditingController endtDateController = TextEditingController();
  TextEditingController destenationController = TextEditingController();
  TextEditingController vehicleTypeController = TextEditingController();
  TextEditingController chooseTypeController = TextEditingController();
  String token = '';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TransportTypeForBookCubit(),
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 30, left: 20, right: 20),
          child: Form(
            key: formkey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                        size: 27,
                      )),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    'Transportation',
                    style: AppStyles.poppinsSemiBold32.copyWith(
                        fontWeight: FontWeight.w500, color: Constant.mainColor),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  TransportationCategoryListview(),
                  SizedBox(
                    height: 25,
                  ),
                  Center(child: BookRidePlanText()),
                  SizedBox(
                    height: 25,
                  ),
                  BuildTextformFild(
                    id: 5,
                    title: 'Choose Vehicle',
                    controller: chooseTypeController,
                  ),
                  BuildTextformFild(
                    id: 6,
                    title: 'Vehicle Type',
                    controller: vehicleTypeController,
                  ),
                  BuildTextformFild(
                    controller: destenationController,
                    id: 3,
                    title: 'Destination',
                  ),
                  BuildTextformFild(
                    controller: startDateController,
                    id: 1,
                    title: 'Start Date',
                  ),
                  BuildTextformFild(
                    controller: endtDateController,
                    id: 2,
                    title: 'End Date',
                  ),
                  Center(
                      child: BlocListener<BookTransportationCubit,
                          BookTransportationState>(
                    listener: (context, state) {
                      if (state is BookTransportationFailure) {
                        showMessegeForUser(
                            context: context,
                            color: Colors.red,
                            messege: 'You failed to book transportation');
                      } else if (state is BookTransportationSuccess) {
                        showMessegeForUser(
                          context: context,
                          color: Colors.green,
                          messege:
                              'You have successfully booked the transportation',
                        );
                      }
                    },
                    child: SelectBottom(
                      onTap: () {
                        if (formkey.currentState!.validate()) {
                          formkey.currentState!.save();

                          Map<String, dynamic>? userInfo =
                              UserInfo.getUserInfo();

                          token = userInfo['token'];

                          log('token is $token');
                          Map<String, dynamic> body = {
                            "start": startDateController.text,
                            "end": endtDateController.text,
                            "location": destenationController.text,
                            "privateTransportId":
                                int.tryParse(vehicleTypeController.text)
                          };
                          BlocProvider.of<BookTransportationCubit>(context)
                              .sendDataToServices(token: token, bodyData: body);
                        }
                      },
                    ),
                  )),
                  SizedBox(
                    height: 35,
                  ),
                  // Expanded(
                  //   child: Center(
                  //     child: CommomentAboutOurServices(),
                  //   ),
                  // ),
                  // SizedBox(
                  //   height: 10,
                  // )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
