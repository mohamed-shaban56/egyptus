import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/clip_word_function.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/musuim/manger/favorite_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteInfoName extends StatelessWidget {
  const FavoriteInfoName({
    super.key,
    required this.object,
    required this.index,
  });

  final dynamic object;
  final int index;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            get3word(object.name, 2),
            style: AppStyles.poppinsRegular11,
            overflow: TextOverflow.ellipsis,
          ),
          Spacer(),
          PopupMenuButton(
              icon: Icon(Icons.more_horiz),
              onSelected: (value) {
                if (value == 'delete') {
                  if (object is HotelModel) {
                    BlocProvider.of<FavoritCubit>(context)
                        .deleteFavHotel(index: index);

                    BlocProvider.of<FavoritCubit>(context).loadHotelFav();
                  } else {
                    BlocProvider.of<FavoritCubit>(context)
                        .deleteFavMusuem(index: index);

                    BlocProvider.of<FavoritCubit>(context).loadFavMusuem();
                  }
                }
              },
              itemBuilder: (context) =>
                  [PopupMenuItem(value: 'delete', child: Text('Delete'))])
        ],
      ),
    );
  }
}
