import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageFilters extends StatefulWidget {
  const HomePageFilters({super.key});

  @override
  State<HomePageFilters> createState() => _HomePageFiltersState();
}

class _HomePageFiltersState extends State<HomePageFilters> {
  bool togle = false;

  void toggle() {
    setState(() {
      togle = !togle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(onPressed: toggle, icon: Icon(Icons.sort)),
        TextButton(
            onPressed: () {
              BlocProvider.of<HotelCubit>(context).getMaxRate();
            },
            child: AnimatedDefaultTextStyle(
                style: AppStyles.poppinsSemiBold16.copyWith(
                    color: togle ? Constant.mainColor : Colors.white,
                    fontSize: 14),
                duration: Duration(seconds: 2),
                child: Text('Max Rate'))),
        TextButton(
            onPressed: () {
              BlocProvider.of<HotelCubit>(context).getMaxPrice();
            },
            child: AnimatedDefaultTextStyle(
                style: AppStyles.poppinsSemiBold16.copyWith(
                    color: togle ? Constant.mainColor : Colors.white,
                    fontSize: 14),
                duration: Duration(seconds: 2),
                child: Text('Max Price'))),
        TextButton(
            onPressed: () {
              BlocProvider.of<HotelCubit>(context).getMinimomPrice();
            },
            child: AnimatedDefaultTextStyle(
                style: AppStyles.poppinsSemiBold16.copyWith(
                    color: togle ? Constant.mainColor : Colors.white,
                    fontSize: 14),
                duration: Duration(seconds: 2),
                child: Text('Minimum Rate'))),
      ],
    );
  }
}
