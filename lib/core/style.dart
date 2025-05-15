import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Style {
  static const appbarStyle = TextStyle(fontSize: 24, color: Colors.white);
  static TextStyle inknutAntiquaFont =
      GoogleFonts.inknutAntiqua(fontSize: 32, color: Color(0xFFEBD778));
  static TextStyle inknutAntiquaFont14 =
      GoogleFonts.inknutAntiqua(fontSize: 14, color: Color(0xFFEBD778));
  // static TextStyle inriaSerifFont =
  //     GoogleFonts.inriaSerif(fontSize: 16, color: Color(0xFFEBD778));
  static const passwordStyle = TextStyle(
      fontSize: 20,
      color: Color.fromARGB(255, 49, 129, 194),
      fontWeight: FontWeight.w400,
      fontStyle: FontStyle.italic);
  static const singStyle =
      TextStyle(fontSize: 15, color: Colors.black, fontWeight: FontWeight.w500);
  static const addTaskStyle = TextStyle(fontSize: 20, color: Colors.white);
  static const registerStyle =
      TextStyle(fontSize: 25, color: Colors.black, fontWeight: FontWeight.w600);
}
