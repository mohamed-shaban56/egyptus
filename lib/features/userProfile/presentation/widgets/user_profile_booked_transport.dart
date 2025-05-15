import 'dart:developer';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_cubit.dart';
import 'package:egyptus/features/dashboard/presentation/view/user_page.dart';
import 'package:egyptus/features/userProfile/data/user_profile_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Booked extends StatelessWidget {
  const Booked({super.key, required this.userProfileModel, required this.id});
  final UserProfileModel userProfileModel;
  final double id;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: GestureDetector(
      onTap: () {
        Map<String, dynamic> userInfo = UserInfo.getUserInfo();
        String token = userInfo['token'];
        switch (id) {
          case 1:
            {
              BlocProvider.of<GetBookedDataCubit>(context)
                  .getTransport(token: token);
              log('token is =====> $token');
              Navigator.pushNamed(context, UserPage.id);
            }

            break;
          case 2:
            {
              BlocProvider.of<GetBookedDataCubit>(context)
                  .getEvent(token: token);
              Navigator.pushNamed(context, UserPage.id);
            }

            break;
          case 3:
            {
              BlocProvider.of<GetBookedDataCubit>(context)
                  .getGuide(token: token);
              Navigator.pushNamed(context, UserPage.id);
            }
            break;
        }
      },
      child: Card(
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            textDirection: id == 2 ? TextDirection.rtl : TextDirection.ltr,
            children: [
              Container(
                height: 90,
                width: 150,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(userProfileModel.image)),
                    borderRadius: BorderRadius.circular(16)),
              ),
              SizedBox(
                width: 20,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userProfileModel.title,
                        style: AppStyles.poppinsSemiBold14
                            .copyWith(color: Color(0xff020032))),
                    Text(
                      userProfileModel.subTitle,
                      style: AppStyles.interRegular10,
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    ));
  }

  // String getToken() {
  //   String token = '';
  //   var userInfo = UserInfo.getUserInfo();
  //   if (userInfo != null) {
  //     token = userInfo['token'];
  //   }
  //   return token;
  // }
}
