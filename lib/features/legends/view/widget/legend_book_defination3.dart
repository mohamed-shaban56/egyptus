import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class LegendBookDefination3 extends StatelessWidget {
  const LegendBookDefination3({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 80, right: 70),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '•',
            style: TextStyle(fontSize: 20, height: 1),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: Text(
              ' Osiris became the ruler of the afterlife, symbolizing',
              style:
                  AppStyles.poppinsRegular11.copyWith(color: Color(0xff3E3C3C)),
            ),
          ),
        ],
      ),
    );
  }
}
