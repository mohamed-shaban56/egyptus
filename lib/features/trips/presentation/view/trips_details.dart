import 'dart:ui';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TripsDetails extends StatelessWidget {
  const TripsDetails({super.key, required this.tripeModel});
  final TripeModel tripeModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                  'https://egyptos.runasp.net/${tripeModel.imgeauarl}'))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 27,
                )),
            Spacer(),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                child: Container(
                  height: 600,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: Text(
                                tripeModel.name,
                                style: GoogleFonts.inika(
                                    fontSize: 20, color: Colors.white),
                              ),
                            ),
                            SizedBox(
                              width: 25,
                            ),
                            Text(
                              '3,4',
                              style: GoogleFonts.inika(
                                  fontSize: 18, color: Colors.white),
                            ),
                            Icon(
                              Icons.star,
                              color: Colors.amber,
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              '${tripeModel.price}',
                              style: AppStyles.poppinsMedum20
                                  .copyWith(color: Colors.white, height: 2),
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text(
                              r'$',
                              style: AppStyles.poppinsMedum20
                                  .copyWith(color: Colors.white, height: 2),
                            ),
                          ],
                        ),
                        IntrinsicWidth(
                            child: ListTile(
                          contentPadding: EdgeInsets.all(0),
                          leading: Icon(
                            Icons.calendar_month,
                            color: Colors.white,
                          ),
                          title: Text(
                            tripeModel.date.substring(0, 10),
                            style: AppStyles.poppinsMedum20.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        )),
                        Text(
                          tripeModel.desc.substring(0, 200),
                          style: AppStyles.poppinsRegular14
                              .copyWith(color: Colors.white),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Reviews',
                          style: GoogleFonts.inika(
                              fontSize: 20, color: Colors.white),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SizedBox(
                          height: 180,
                          child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: 4,
                              itemBuilder: (context, index) => Padding(
                                    padding: const EdgeInsets.only(right: 16),
                                    child: Container(
                                      height: 70,
                                      width: 300,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        color: Colors.white,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12),
                                        child: Text(
                                          'My trip to Aswan was absolutely unforgettable! From the moment I arrived, I was captivated by the citys peaceful atmosphere and breathtaking Nile views. Visiting the Philae Temple on an island in the middle of the river was a magical experience, especially during sunset. The Nubian Village was another',
                                          style: AppStyles.poppinsRegular14
                                              .copyWith(
                                                  color: Color(0xff616060)),
                                        ),
                                      ),
                                    ),
                                  )),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
