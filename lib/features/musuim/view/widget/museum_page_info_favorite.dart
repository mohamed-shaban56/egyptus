import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/manger/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class MuseumPageInfoFavorite extends StatefulWidget {
  const MuseumPageInfoFavorite({super.key, required this.musumModel});
  final MusumModel musumModel;
  @override
  State<MuseumPageInfoFavorite> createState() => _MuseumPageInfoFavoriteState();
}

class _MuseumPageInfoFavoriteState extends State<MuseumPageInfoFavorite> {
  bool flage = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'from 9:00 AM to 5:00 PM 🕘',
          style: AppStyles.poppinsRegular10.copyWith(color: Colors.green),
        ),
        SizedBox(
          width: 10,
        ),
        IconButton(
            padding: EdgeInsets.all(0),
            onPressed: () {
              setState(() {
                flage = !flage;
              });
              if (flage == true) {
                BlocProvider.of<FavoritCubit>(context)
                    .addFavMusuem(musumModel: widget.musumModel);
              }
            },
            icon: flage
                ? Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 25,
                  )
                : Icon(
                    FontAwesomeIcons.heart,
                    size: 25,
                  ))
      ],
    );
  }
}
