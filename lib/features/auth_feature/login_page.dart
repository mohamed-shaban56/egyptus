import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/auth_feature/manger/auth_cubit.dart';
import 'package:egyptus/features/auth_feature/Login_page_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/build_appBar.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  static const id = 'LoginPage';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Constant.mainColor,
        appBar: buildAppBar(context, title: 'Login'),
        body: LoginPageBody(),
      ),
    );
  }
}
//  body: Container(
//             decoration: BoxDecoration(
//                 image: DecorationImage(
//                     fit: BoxFit.cover,
//                     image: AssetImage('asset/image/bacck.png'))),
//             child: LoginPageBody(),
