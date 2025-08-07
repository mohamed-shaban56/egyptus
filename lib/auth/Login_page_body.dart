import 'dart:developer';
import 'package:egyptus/auth/manger/auth_cubit.dart';
import 'package:egyptus/auth/manger/auth_state.dart';
import 'package:egyptus/auth/splash_view.dart';
import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'widgets/custom_elevated_button.dart';
import 'widgets/custom_text_fild.dart';

class LoginPageBody extends StatefulWidget {
  const LoginPageBody({
    super.key,
  });

  @override
  State<LoginPageBody> createState() => _LoginPageBodyState();
}

class _LoginPageBodyState extends State<LoginPageBody> {
  String? password, email;
  GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return ListView(children: [
      Column(
        children: [
          // Container(
          //   height: 190,
          //   width: 150,
          //   decoration: BoxDecoration(
          //       color: Colors.amber,
          //       image: DecorationImage(
          //           fit: BoxFit.cover,
          //           image: AssetImage(ImageAssets.authLogo))),
          // ),
          Image.asset(
            ImageAssets.authLogo,
            scale: 2,
          ),
          Text(
            'Sign in',
            style: AppStyles.poppinsBold24,
          ),
        ],
      ),
      SizedBox(
        height: 30,
      ),
      Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 30,
              ),
              CustomTextFormfild(
                title: 'Email',
                hintext: 'user33@gmail.com',
                icon: Icons.email,
                onSaved: (data) {
                  setState(() {
                    email = data;
                  });
                },
              ),
              CustomTextFormfild(
                hintext: '***********',
                icon: Icons.lock,
                isPassword: true,
                onSaved: (data) {
                  setState(() {
                    password = data;
                  });
                },
                title: 'Password',
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  'Forget Password',
                  style: AppStyles.poppinsSemiBold18
                      .copyWith(color: Colors.black, fontSize: 22),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listener: (context, state) {
                        if (state is AuthStateSuccess) {
                          log({state.response}.toString());
                          Navigator.pushNamed(context, SplashView.id);
                        } else if (state is AuthStateFailure) {
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(state.error)));
                          log(state.error);
                        }
                      },
                      builder: (context, state) {
                        return customElevatedButton(
                          title: state is AuthStateLoading
                              ? 'Loading...'
                              : 'Login in',
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              formKey.currentState!.save();
                              context.read<AuthCubit>().login(
                                  {"email": email, "password": password});
                            }
                          },
                          width: double.infinity,
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Dont have an Account?',
                      style: AppStyles.poppinsRegular16),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      'Sign Up ',
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    ]);
  }
}
