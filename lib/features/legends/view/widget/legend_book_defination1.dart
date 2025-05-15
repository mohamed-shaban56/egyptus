import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class legendBookDefination1 extends StatelessWidget {
  const legendBookDefination1({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 80, right: 70, bottom: 10),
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
              ' Osiris, the just ruler of Egypt, was betrayed and murdered by his jealous brother Set, who dismembered his body and scattered the pieces.',
              style:
                  AppStyles.poppinsRegular11.copyWith(color: Color(0xff3E3C3C)),
            ),
          ),
        ],
      ),
    );
  }
}
