import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommomentAboutOurServices extends StatelessWidget {
  const CommomentAboutOurServices({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      // height: 200,
      decoration: BoxDecoration(
          color: Color(0xff020032), borderRadius: BorderRadius.circular(7)),
      child: Column(
        children: [
          ListTile(
            leading: Image.asset(ImageAssets.usersFeedBack),
            title: FittedBox(
              child: Text(
                'Vincent Farre',
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Colors.white),
              ),
            ),
            subtitle: FittedBox(
              child: Text(
                'Étudiant CFA CODIS, Paris',
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    fontSize: 10,
                    color: Colors.white),
              ),
            ),
          ),
          Wrap(
            children: [
              Text(
                'I recently used Egyptus for my trip, and it was a fantastic experience! The booking process was seamles, and the driver was professional and friendly.',
                style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    color: Colors.white),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class TopWideBottomNarrowClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    // النقطة العليا اليسرى
    path.moveTo(0, 0);

    // النقطة العليا اليمنى
    path.lineTo(size.width, 0);

    // النقطة السفلى اليمنى (أضيق)
    path.lineTo(size.width * .9, size.height);

    // النقطة السفلى اليسرى (أضيق)
    path.lineTo(size.width * 0.1, size.height);

    // إغلاق المسار
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
