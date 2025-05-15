import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class LegendBookDefination2 extends StatelessWidget {
  const LegendBookDefination2({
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
              ' Isis, Osiris’ devoted wife, searched for his remains, reassembled him, and temporarily revived him with magic.',
              style:
                  AppStyles.poppinsRegular11.copyWith(color: Color(0xff3E3C3C)),
            ),
          ),
        ],
      ),
    );
  }
}
