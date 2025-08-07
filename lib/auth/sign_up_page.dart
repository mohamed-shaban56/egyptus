import 'package:egyptus/auth/manger/auth_cubit.dart';

import 'package:egyptus/auth/sign_up_page_body.dart';
import 'package:egyptus/core/utliz/app_styls.dart';

import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});
  static const id = 'SignUpPage';
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.sizeOf(context).height;
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SignUpPromot(
                height: height,
              ),
            ),
            Positioned(
              top: height / 5, // بعد لون الخلفية
              left: 0,
              right: 0,
              bottom: 0,
              child: SignUpPageBody(),
            ),
          ],
        ),
      ),
    );
  }
}

class SignUpPromot extends StatelessWidget {
  final double height;
  const SignUpPromot({
    super.key,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height / 3,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
            colors: [
              Constant.mainColor,
              Constant.mainColor,
              Constant.mainColor,
              Color(0xFF003366),
              Color(0xFF003366),
            ]),
        color: Constant.mainColor,
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacer(),
            Text(
              'Sign Up',
              style: AppStyles.poppinsBold24.copyWith(color: Colors.white),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              'Enter your Email and Password to Sign Up',
              style: AppStyles.poppinsRegular14.copyWith(color: Colors.white),
            ),
            SizedBox(
              height: 100,
            )
          ],
        ),
      ),
    );
  }
}
