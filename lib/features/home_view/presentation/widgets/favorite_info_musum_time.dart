import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class FavoriteInfoMusumTime extends StatelessWidget {
  const FavoriteInfoMusumTime({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ' The museum is open :',
          style: AppStyles.poppinsRegular10.copyWith(height: 1),
        ),
        Text(
          'from 9:00 AM to 5:00 PM 🕘',
          style: AppStyles.poppinsRegular10.copyWith(color: Colors.green),
        ),
      ],
    );
  }
}
