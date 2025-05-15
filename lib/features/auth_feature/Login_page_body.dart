import 'dart:developer';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/auth_feature/manger/auth_cubit.dart';
import 'package:egyptus/features/auth_feature/manger/auth_state.dart';
import 'package:egyptus/features/auth_feature/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'widgets/custom_elevated_button.dart';
import 'widgets/custom_text_fild.dart';
import 'widgets/login_with_google.dart';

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
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 50,
              ),
              Row(
                children: [
                  Text(
                    'Welcome back',
                    style: AppStyles.poppinsRegular11
                        .copyWith(color: Color(0xFFEBD778), fontSize: 16),
                  ),
                  Spacer(),
                  Image.asset(
                    'asset/image/2vec.png',
                    scale: 10,
                  )
                ],
              ),
              SizedBox(
                height: 30,
              ),
              CustomTextFormfild(
                hintext: 'email',
                onSaved: (data) {
                  setState(() {
                    email = data;
                  });
                },
              ),
              CustomTextFormfild(
                hintext: 'Password',
                onSaved: (data) {
                  setState(() {
                    password = data;
                  });
                },
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Text(
                    'Forget Password',
                    style: AppStyles.poppinsSemiBold18
                        .copyWith(color: Color(0xFFEBD778), fontSize: 22),
                  ),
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
                          title:
                              state is AuthStateLoading ? 'Loading..' : 'Login',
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
                children: [
                  Expanded(child: Divider()),
                  Text(
                    '  OR  ',
                    style: AppStyles.poppinsRegular14
                        .copyWith(color: Color(0xFFEBD778)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              SignWithGoogle(),
              SizedBox(
                height: 15,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'I dont have account?',
                    style: AppStyles.poppinsSemiBold18
                        .copyWith(color: Color(0xFFEBD778)),
                  ),
                  TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        'Sign Up',
                        style: AppStyles.poppinsSemiBold18
                            .copyWith(color: Color(0xFFFAF3C1)),
                      ))
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
