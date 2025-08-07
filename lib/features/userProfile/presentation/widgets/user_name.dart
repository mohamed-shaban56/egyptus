import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:flutter/material.dart';

class UserName extends StatefulWidget {
  const UserName({
    super.key,
  });

  @override
  State<UserName> createState() => _UserNameState();
}

class _UserNameState extends State<UserName> {
  Map<String, dynamic> userInfo = UserInfo.getUserInfo();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ' ${userInfo['firstName']} ${userInfo['lastName']}',
          style: AppStyles.inikaBold21.copyWith(fontSize: 16),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Text(
            '${userInfo['email']}',
            style: AppStyles.inikaBold21
                .copyWith(fontSize: 12, color: Color(0xAA000000)),
          ),
        ),
      ],
    );
  }
}
