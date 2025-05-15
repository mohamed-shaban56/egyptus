import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BookRidePlanText extends StatelessWidget {
  const BookRidePlanText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Book riders anywhere',
          style: AppStyles.poppinsSemiBold24
              .copyWith(color: Color(0xff020032), fontSize: 22),
        ),
        Text(
          'Travel more? Plan your ride !!',
          style: GoogleFonts.montserrat(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xff020032)),
        )
      ],
    );
  }
}
