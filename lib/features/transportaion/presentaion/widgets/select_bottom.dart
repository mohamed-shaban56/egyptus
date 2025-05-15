import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SelectBottom extends StatelessWidget {
  const SelectBottom({super.key, required this.onTap});
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40,
          width: 206,
          decoration: BoxDecoration(
              color: Color(0xff020032),
              borderRadius: BorderRadius.circular(30)),
          child: Center(
            child: Text(
              'Select',
              style: GoogleFonts.montserrat(
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                  color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
