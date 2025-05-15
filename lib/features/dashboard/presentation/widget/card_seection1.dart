import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:egyptus/features/dashboard/manger/cubit/delete_book_cubit.dart';
import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CardSection1 extends StatelessWidget {
  const CardSection1({super.key, required this.tempid, required this.Bookid});
  final int tempid;
  final int Bookid;
  @override
  Widget build(BuildContext context) {
    dynamic TypeOfbook;
    switch (tempid) {
      case 1:
        TypeOfbook = 'Transportation';
        break;

      case 2:
        TypeOfbook = 'Guide';
        break;

      case 3:
        TypeOfbook = 'Event';
        break;
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        CircleAvatar(
          backgroundImage: AssetImage(
            'asset/image/fhfh.png',
          ),
        ),
        Text(
          TypeOfbook,
          style: AppStyles.poppinsBold16
              .copyWith(fontSize: 14, color: Constant.mainColor),
        ),
        ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              String token = '';
              var userInfo = UserInfo.getUserInfo();

              token = userInfo['token'];

              if (tempid == 3) {
                await BlocProvider.of<DeleteBookCubit>(context)
                    .deleteEvent(id: Bookid, token: token);

                BlocProvider.of<GetBookedDataCubit>(context)
                    .getEvent(token: token);
              } else if (tempid == 2) {
                await BlocProvider.of<DeleteBookCubit>(context)
                    .deleteGuide(id: Bookid, token: token);

                BlocProvider.of<GetBookedDataCubit>(context)
                    .getGuide(token: token);
              } else if (tempid == 1) {
                BlocProvider.of<DeleteBookCubit>(context)
                    .deleteTransportation(id: Bookid, token: token);
              }
            },
            child: Text(
              'Remove',
              style: AppStyles.interRegular10
                  .copyWith(fontSize: 14, color: Colors.white),
            ))
      ],
    );
  }
}
