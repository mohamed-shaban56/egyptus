import 'package:egyptus/core/show_messege.dart';
import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/auth_feature/login_page.dart';
import 'package:egyptus/features/auth_feature/manger/auth_cubit.dart';
import 'package:egyptus/features/auth_feature/manger/auth_state.dart';
import 'package:egyptus/features/auth_feature/widgets/custom_elevated_button.dart';
import 'package:egyptus/features/auth_feature/widgets/custom_text_fild.dart';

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
    // TODO: implement initState
    super.initState();
    passwordController.addListener(() {
      setState(() {}); // تحديث الواجهة عند كل تغيير في النص
    });
  }

  final List<String> sex = ['Male', 'Female'];

  final List<String> nationality = [
    'Egyptian',
    'Saudi',
    'Emirati',
    'Kuwaiti',
    'Qatari',
    'Bahraini',
    'Omani',
    'Jordanian',
    'Lebanese',
    'Syrian',
    'Iraqi',
    'Palestinian',
    'Sudanese',
    'Libyan',
    'Tunisian',
    'Algerian',
    'Moroccan',
    'Yemeni',
    'Turkish',
    'American',
    'British',
    'French',
    'German',
    'Canadian',
    'Indian',
    'Pakistani',
    'Chinese',
    'Japanese',
    'Russian'
  ];

  final GlobalKey<CustomTextFormfildState> sexFildKey = GlobalKey();

  TextEditingController passwordController = TextEditingController();

  final GlobalKey<CustomTextFormfildState> nationalityKey = GlobalKey();

  GlobalKey<FormState> formKey = GlobalKey();

  String? firstName,
      lastName,
      email,
      password,
      confirmPassword,
      phoneNumber,
      nationalId,
      sexValue,
      nationalityId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Form(
        key: formKey,
        child: ListView(
          children: [
            SizedBox(
              height: 30,
            ),
            CustomTextFormfild(
              hintext: 'first name',
              keyBoardType: TextInputType.text,
              onSaved: (data) {
                setState(() {
                  firstName = data;
                });
              },
            ),
            CustomTextFormfild(
              hintext: 'lastname',
              keyBoardType: TextInputType.text,
              onSaved: (data) {
                setState(() {
                  lastName = data;
                });
              },
            ),
            CustomTextFormfild(
              keyBoardType: TextInputType.emailAddress,
              hintext: 'Email',
              icon: Icons.email,
              onSaved: (data) {
                setState(() {
                  email = data;
                });
              },
            ),
            CustomTextFormfild(
              key: sexFildKey,
              hintext: 'Sex',
              isDropIconButton: true,
              dropItem: sex,
            ),
            CustomTextFormfild(
              hintext: 'National id',
              keyBoardType: TextInputType.number,
              onSaved: (data) {
                setState(() {
                  nationalId = data;
                });
              },
            ),
            CustomTextFormfild(
              key: nationalityKey,
              hintext: 'Nationality',
              isDropIconButton: true,
              dropItem: nationality,
            ),
            CustomTextFormfild(
              controller: passwordController,
              isPassword: true,
              hintext: 'Password',
              icon: Icons.visibility_off,
              onSaved: (data) {
                setState(() {
                  password = data;
                });
              },
            ),
            CustomTextFormfild(
              confirmpassword: confirmPassword,
              hintext: 'Confirm password',
              onSaved: (data) {
                setState(() {
                  confirmPassword = data;
                });
              },
            ),
            CustomTextFormfild(
              hintext: 'Phone number',
              keyBoardType: TextInputType.phone,
              icon: Icons.phone,
              onSaved: (data) {
                setState(() {
                  phoneNumber = data;
                });
              },
            ),
            SizedBox(
              height: 20,
            ),
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is AuthStateSuccess) {
                  showMessege(context, Colors.green,
                      messege: state.response['message']);

                  Navigator.pushNamed(context, LoginPage.id);
                } else if (state is AuthStateFailure) {
                  showMessege(context, Colors.red, messege: state.error);
                }
              },
              builder: (context, state) {
                return customElevatedButton(
                    title:
                        state is AuthStateLoading ? 'Loading....' : 'Sign Up',
                    width: double.infinity,
                    onPressed: () {
                      sexValue = sexFildKey.currentState!.getSelectedvalue();
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        context.read<AuthCubit>().signUp({
                          'FirstName': firstName,
                          'LastName': lastName,
                          'Email': email,
                          'NationalId': nationalId,
                          'NationalityId': 1,
                          'PhoneNumber': phoneNumber,
                          'Sex': sexValue,
                          'Password': password,
                          'ConfirmPassword': confirmPassword,
                        });
                      }
                    });
              },
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account?',
                  style: AppStyles.poppinsSemiBold18
                      .copyWith(color: Color(0xFFEBD778)),
                ),
                TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, LoginPage.id);
                    },
                    child: Text(
                      'Sign in',
                      style: AppStyles.poppinsSemiBold18
                          .copyWith(color: Color(0xFFFAF3C1)),
                    ))
              ],
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }

  ScaffoldFeatureController<SnackBar, SnackBarClosedReason> buildSnackBar(
      BuildContext context,
      {required String messege,
      Color? color}) {
    return ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        backgroundColor: color ?? Colors.black, content: Text(messege)));
  }
}
