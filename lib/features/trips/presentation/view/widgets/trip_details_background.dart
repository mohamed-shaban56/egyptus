import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:flutter/material.dart';

class TripDetailsBackground extends StatelessWidget {
  const TripDetailsBackground({
    super.key,
    required this.tripeModel,
  });

  final TripeModel tripeModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: NetworkImage(
                  'https://egyptos.runasp.net/${tripeModel.imgeauarl}'))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Constant.mainColor,
                  size: 27,
                )),
          ),
          Spacer(),
          Container(
            height: 20,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25))),
          )
        ],
      ),
    );
  }
}
