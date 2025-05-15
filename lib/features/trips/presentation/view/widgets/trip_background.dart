import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TripsBackground extends StatelessWidget {
  const TripsBackground({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
          // borderRadius: BorderRadius.only(
          //   bottomLeft: Radius.circular(20),
          //   bottomRight: Radius.circular(20),
          // ),
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(ImageAssets.tripsBackground))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
              padding: EdgeInsets.only(top: 20, left: 20),
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 27,
              )),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 40),
            child: Wrap(
              children: [
                Text(
                  'We hope you enjoy your journey in exploring the beauty of Egypt',
                  style: GoogleFonts.redressed(
                      fontWeight: FontWeight.w400,
                      fontSize: 32,
                      color: Colors.white),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
