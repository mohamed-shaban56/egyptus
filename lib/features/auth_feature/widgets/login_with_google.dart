import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/auth_feature/widgets/login_in_with_google_implement.dart';
import 'package:flutter/material.dart';

class SignWithGoogle extends StatelessWidget {
  const SignWithGoogle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await LogInWithGoogleImplement().signInWithGoogle(context);
      },
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: Color(0xFFEBD778)),
            borderRadius: BorderRadius.circular(30)),
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Row(
            children: [
              SizedBox(
                width: 100,
              ),
              Image.asset(
                'asset/image/google.png',
                scale: 15,
              ),
              SizedBox(
                width: 10,
              ),
              Row(
                children: [
                  Text('Sign with',
                      style: AppStyles.poppinsRegular14
                          .copyWith(fontSize: 14, color: Color(0xFFD77880))),
                  Text('Google',
                      style: AppStyles.poppinsRegular14
                          .copyWith(fontSize: 14, color: Color(0xFFEBD778))),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
