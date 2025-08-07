import 'dart:developer';
import 'package:egyptus/auth/login_page.dart';
import 'package:egyptus/auth/manger/auth_cubit.dart';
import 'package:egyptus/auth/manger/auth_state.dart';
import 'package:egyptus/auth/widgets/custom_elevated_button.dart';
import 'package:egyptus/auth/widgets/custom_text_fild.dart';
import 'package:egyptus/core/show_messege.dart';
import 'package:egyptus/core/utliz/app_styls.dart';
// import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPageBody extends StatefulWidget {
  const SignUpPageBody({super.key});

  @override
  State<SignUpPageBody> createState() => _SignUpPageBodyState();
}

class _SignUpPageBodyState extends State<SignUpPageBody> {
  @override
  void initState() {
    super.initState();
    passwordController.addListener(() {
      setState(() {}); // تحديث الواجهة عند كل تغيير في النص
    });
  }

  TextEditingController passwordController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey();

  String? firstName, lastName, email, password, confirmPassword;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ListView(
        children: [
          // SizedBox(
          //   height: 30,
          // ),
          Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: Padding(
              padding: const EdgeInsets.only(left: 15, right: 15, top: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextFormfild(
                          hintext: 'Name ',
                          title: 'First Name',
                          icon: Icons.person,
                          keyBoardType: TextInputType.text,
                          onSaved: (data) {
                            setState(() {
                              firstName = data;
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      Expanded(
                        child: CustomTextFormfild(
                          title: 'Last Name',
                          hintext: 'Name ',
                          icon: Icons.person,
                          keyBoardType: TextInputType.text,
                          onSaved: (data) {
                            setState(() {
                              lastName = data;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  CustomTextFormfild(
                    keyBoardType: TextInputType.emailAddress,
                    hintext: 'user31@gmail.com',
                    title: 'Email',
                    icon: Icons.email,
                    onSaved: (data) {
                      setState(() {
                        email = data;
                      });
                    },
                  ),
                  CustomTextFormfild(
                    controller: passwordController,
                    isPassword: true,
                    hintext: '***********',
                    title: 'Password',
                    icon: Icons.lock,
                    onSaved: (data) {
                      setState(() {
                        password = data;
                      });
                    },
                  ),
                  CustomTextFormfild(
                    confirmpassword: confirmPassword,
                    isPassword: true,
                    hintext: '***********',
                    title: 'Confirm Password',
                    icon: Icons.lock,
                    onSaved: (data) {
                      setState(() {
                        confirmPassword = data;
                      });
                    },
                  ),
                  SizedBox(
                    height: 20,
                  ),
                ],
              ),
            ),
          ),
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthStateSuccess) {
                showMessegeForUser(
                    context: context,
                    color: Colors.green,
                    messege: state.response['message']);

                Navigator.pushNamed(context, LoginPage.id);
              } else if (state is AuthStateFailure) {
                showMessegeForUser(
                    context: context,
                    color: Colors.red,
                    messege: 'You filed to sign up ');
                log(state.error);
              }
            },
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: customElevatedButton(
                    title:
                        state is AuthStateLoading ? 'Loading....' : 'Sign up',
                    width: double.infinity,
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        context.read<AuthCubit>().signUp({
                          'FirstName': firstName,
                          'LastName': lastName,
                          'Email': email,
                          'NationalId': '0123 3456 7654',
                          'NationalityId': 1,
                          'PhoneNumber': '01011416310',
                          'Sex': 'man',
                          'Password': password,
                          'ConfirmPassword': confirmPassword,
                        });
                      }
                    }),
              );
            },
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Already have an Account?',
                  style: AppStyles.poppinsRegular16),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, LoginPage.id);
                },
                child: Text(
                  'Sign in ',
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
