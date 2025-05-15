import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:egyptus/features/trips/presentation/view/trips_details.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContainerSection2Info extends StatelessWidget {
  const ContainerSection2Info({super.key, required this.tripeModel});
  final TripeModel tripeModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          clipName(name: tripeModel.name, length: tripeModel.name.length),
          style: GoogleFonts.inika(
              fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
        ),
        Row(
          children: [
            Text(
              tripeModel.date.substring(0, 10),
              style: GoogleFonts.inika(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Colors.white),
            ),
            Spacer(),
            Text(
              'Learn More',
              style: GoogleFonts.inika(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.white),
            ),
            IconButton(
                padding: EdgeInsets.all(0),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => TripsDetails(
                                tripeModel: tripeModel,
                              )));
                },
                icon: Icon(
                  Icons.chevron_right,
                  size: 22,
                  color: Colors.white,
                ))
          ],
        )
      ],
    );
  }

  String clipName({required String name, required int length}) {
    String result = length >= 25 ? name.substring(0, 25) : name;
    return result;
  }
}
