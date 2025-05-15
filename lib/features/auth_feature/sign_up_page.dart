import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/auth_feature/manger/auth_cubit.dart';
import 'package:egyptus/features/auth_feature/widgets/build_appBar.dart';
import 'package:egyptus/features/auth_feature/sign_up_page_body.dart';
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
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Constant.mainColor,
        appBar: buildAppBar(context, title: 'Sign Up'),
        body: SignUpPageBody(),
      ),
    );
  }
}
// body: Container(
//             decoration: BoxDecoration(
//                 image: DecorationImage(
//                     fit: BoxFit.cover,
//                     image: AssetImage('asset/image/bacck.png'))),
//             child: SignUpPageBody(),
