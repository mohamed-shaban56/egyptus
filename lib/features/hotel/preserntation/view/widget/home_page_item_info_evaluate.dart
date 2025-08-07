import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/musuim/manger/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class HotelPageItemInfoEvaluate extends StatefulWidget {
  const HotelPageItemInfoEvaluate({
    super.key,
    required this.hotelModel,
  });

  final HotelModel hotelModel;

  @override
  State<HotelPageItemInfoEvaluate> createState() =>
      _HotelPageItemInfoEvaluateState();
}

class _HotelPageItemInfoEvaluateState extends State<HotelPageItemInfoEvaluate> {
  bool flage = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.star,
          color: Colors.amber,
        ),
        Icon(
          Icons.star,
          color: Colors.amber,
        ),
        Icon(
          Icons.star,
          color: Colors.amber,
        ),
        SizedBox(
          width: 5,
        ),
        Text(
          widget.hotelModel.rate.toString(),
          style: AppStyles.poppinsSemiBold16.copyWith(color: Colors.white),
        ),
        Spacer(),
        IconButton(
            onPressed: () {
              setState(() {
                flage = !flage;
              });
              if (flage == true) {
                BlocProvider.of<FavoritCubit>(context)
                    .addHotelFav(hotelModel: widget.hotelModel);
              }
            },
            icon: Icon(
              flage ? Icons.favorite : FontAwesomeIcons.heart,
              color: Colors.white,
              size: 26,
            )),
      ],
    );
  }
}
