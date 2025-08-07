import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'build_outline_inputBorder.dart';

class HotelSearchWidget extends StatefulWidget {
  const HotelSearchWidget({super.key});

  @override
  State<HotelSearchWidget> createState() => _HotelSearchWidgetState();
}

String? selectedValue;
String? keyword;

class _HotelSearchWidgetState extends State<HotelSearchWidget> {
  @override
  Widget build(BuildContext context) {
    return TextField(
        onChanged: (value) {
          setState(() {
            keyword = value;
          });

          BlocProvider.of<HotelCubit>(context).getHotelData(value);
        },
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
          filled: true,
          fillColor: Colors.white,
          hintText: 'search',
          suffixIcon: Icon(Icons.search),
          hintStyle: AppStyles.interRegular18,
          border: buildOutlineInputBorder(),
          enabledBorder: buildOutlineInputBorder(),
          focusedBorder: buildOutlineInputBorder(),
        ));
  }
}
