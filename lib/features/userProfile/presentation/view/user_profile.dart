import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/userProfile/presentation/widgets/user_image.dart';
import 'package:egyptus/features/userProfile/presentation/widgets/user_name.dart';
import 'package:egyptus/features/userProfile/presentation/widgets/user_profile_background.dart';
import 'package:egyptus/features/userProfile/presentation/widgets/user_profile_booked_transport.dart';
import 'package:egyptus/features/userProfile/presentation/widgets/user_profile_list.dart';
import 'package:flutter/material.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});
  static String id = 'UserProfile';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              UserProfileBackground(),
              Positioned(
                bottom: -50,
                left: 30,
                child: userImage(),
              ),
              Positioned(
                  bottom: -49,
                  left: MediaQuery.sizeOf(context).width / 2.8,
                  child: UserName())
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 20, right: 20, bottom: 15, top: 80),
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('My Bookings', style: AppStyles.inikaBold21),
                      Text(
                        'Tap on any category to view its details',
                        style: AppStyles.inikaRegular16
                            .copyWith(color: Constant.mainColor, height: 1.7),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Booked(
                        id: 1,
                        userProfileModel: userprofileList[0],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Booked(
                        userProfileModel: userprofileList[1],
                        id: 2,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Booked(
                        userProfileModel: userprofileList[2],
                        id: 3,
                      ),
                      SizedBox(
                        height: 30,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
