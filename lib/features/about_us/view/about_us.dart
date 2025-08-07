import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/about_us_body.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});
  static const id = 'about us';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Constant.mainColor,
      appBar: AppBar(
        backgroundColor: Constant.mainColor,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Color(0xffFFFDD0),
            )),
        title: Row(
          children: [
            Image.asset(
              color: Color(0xffEBD778),
              ImageAssets.aboutusLogoRight,
            ),
            Text(
              'About us',
              style: GoogleFonts.inknutAntiqua(
                  fontSize: 32, color: Color(0xffEBD778)),
            ),
            Image.asset(
              color: Color(0xffEBD778),
              ImageAssets.aboutusLogoLeft,
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: AboutUsBody(),
      ),
    );
  }
}
