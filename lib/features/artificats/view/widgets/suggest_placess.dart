import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'suggest_pacess_listview.dart';

class SuggestPlaces extends StatelessWidget {
  const SuggestPlaces({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Do you know?',
            style: GoogleFonts.inika(fontSize: 32, color: Constant.mainColor),
          ),
          SizedBox(
            height: 50,
          ),
          SizedBox(height: 200, child: SuggestPlacessListview())
        ],
      ),
    );
  }
}
