import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/musuim/manger/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteCategory extends StatefulWidget {
  const FavoriteCategory({
    super.key,
  });

  @override
  State<FavoriteCategory> createState() => _FavoriteCategoryState();
}

class _FavoriteCategoryState extends State<FavoriteCategory> {
  bool contanier1 = false;
  bool contanier2 = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              contanier1 = true;
              contanier2 = false;
            });
            BlocProvider.of<FavoritCubit>(context).loadFavMusuem();
          },
          child: Container(
            height: 43,
            width: 150,
            decoration: BoxDecoration(
                color: contanier1 ? Constant.mainColor : Colors.transparent,
                border: Border.all(),
                borderRadius: BorderRadius.circular(20)),
            child: Center(
              child: Text(
                'Museum',
                style: AppStyles.interRegular18
                    .copyWith(color: contanier1 ? Colors.white : Colors.black),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 20,
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              contanier2 = true;
              contanier1 = false;
            });
            BlocProvider.of<FavoritCubit>(context).loadHotelFav();
          },
          child: Container(
            height: 43,
            width: 150,
            decoration: BoxDecoration(
                color: contanier2 ? Constant.mainColor : Colors.transparent,
                border: Border.all(),
                borderRadius: BorderRadius.circular(20)),
            child: Center(
              child: Text(
                'Hotel',
                style: AppStyles.interRegular18
                    .copyWith(color: contanier2 ? Colors.white : Colors.black),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
