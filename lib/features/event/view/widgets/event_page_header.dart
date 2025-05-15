import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class EventPageHeader extends StatelessWidget {
  const EventPageHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Events',
          style: AppStyles.poppinsSemiBold32.copyWith(color: Color(0xffD99ACC)),
        ),
        Text(
          'Discover our Events',
          style: AppStyles.poppinsSemiBold24
              .copyWith(fontWeight: FontWeight.w500, color: Color(0xffD99ACC)),
        ),
      ],
    );
  }
}
