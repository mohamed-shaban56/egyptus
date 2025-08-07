import 'package:egyptus/core/utliz/constant.dart';

import 'package:egyptus/features/trips/presentation/view/widgets/add_coment_comonent.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class TripAddReview extends StatelessWidget {
  const TripAddReview({super.key, required this.id});
  final num id;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        showDialog(
            context: context,
            builder: (context) => Dialog(
                  insetPadding: EdgeInsets.all(30),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: BorderSide(color: Colors.white, width: 1)),
                  child: Container(
                      color: Colors.white,
                      height: 250,
                      width: double.infinity,
                      child: AddComentComponent(
                        id: id,
                      )),
                ));
      },
      child: Text(
        'Add Review',
        style: GoogleFonts.inika(fontSize: 25, color: Constant.mainColor),
      ),
    );
  }
}
