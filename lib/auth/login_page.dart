import 'package:egyptus/auth/Login_page_body.dart';
import 'package:egyptus/auth/manger/auth_cubit.dart';
// import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  static const id = 'LoginPage';
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        // appBar: AppBar(
        //   title: Text(
        //     'Sign in',
        //     style: AppStyles.poppinsBold24,
        //   ),
        //   centerTitle: true,
        // ),
        backgroundColor: Colors.white,
        body: LoginPageBody(),
      ),
    );
  }
}
