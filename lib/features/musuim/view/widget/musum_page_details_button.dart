import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class MusumPageDetailsButton extends StatelessWidget {
  const MusumPageDetailsButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xffE6D99A),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        onPressed: () {},
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            'Buy a ticket',
            style: AppStyles.poppinsSemiBold24.copyWith(color: Colors.black),
          ),
        ));
  }
}
