import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class UserName extends StatelessWidget {
  const UserName({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mohamed Shaban',
          style: AppStyles.inikaBold21.copyWith(fontSize: 16),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 5),
          child: Text(
            'mohamed@gmail.com',
            style: AppStyles.inikaBold21
                .copyWith(fontSize: 12, color: Color(0xAA000000)),
          ),
        ),
      ],
    );
  }
}
