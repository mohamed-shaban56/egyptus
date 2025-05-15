import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class headerAndDrawer extends StatelessWidget {
  headerAndDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Here you can see the details of the bookings you have made.',
          style: GoogleFonts.inter(
              fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white),
        ),
      ],
    );
  }
}
