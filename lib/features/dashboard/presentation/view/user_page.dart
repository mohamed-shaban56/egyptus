import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/dashboard/manger/cubit/delete_book_cubit.dart';
import 'package:egyptus/features/dashboard/presentation/widget/header_and_drawer.dart';
import 'package:egyptus/features/dashboard/presentation/widget/whit_back_ground.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserPage extends StatelessWidget {
  UserPage({super.key});
  static const id = 'UserPage';

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => DeleteBookCubit(),
        )
      ],
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Constant.mainColor,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
        body: Stack(
          children: [
            Container(
              height: double.infinity,
              width: double.infinity,
              color: Constant.mainColor,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 30, vertical: 80),
                child: headerAndDrawer(),
              ),
            ),
            whiteBackGround()
          ],
        ),
      ),
    );
  }
}
