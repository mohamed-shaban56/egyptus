import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class legendbookdefination extends StatelessWidget {
  const legendbookdefination({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 70, right: 60, top: 10),
      child: Text(
        'One of the most famous Egyptian legends, this myth tells the story of betrayal, resurrection, and the eternal battle between good and evil',
        style: AppStyles.poppinsRegular11.copyWith(color: Color(0xff3E3C3C)),
      ),
    );
  }
}
