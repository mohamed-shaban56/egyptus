import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/home_view/presentation/widgets/favorite_category.dart';
import 'package:egyptus/features/home_view/presentation/widgets/favorite_list_view_item.dart';
import 'package:egyptus/features/musuim/manger/cubit/fav_musuem_state.dart';
import 'package:egyptus/features/musuim/manger/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});
  static const id = 'FavoritePage';

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<FavoritCubit>(context).loadFavMusuem();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back)),
        title: Text(
          'Favorites',
          style: AppStyles.poppinsSemiBold16.copyWith(fontSize: 24),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(
              height: 20,
            ),
            FavoriteCategory(),
            SizedBox(
              height: 30,
            ),
            BlocBuilder<FavoritCubit, FavoriteState>(
              builder: (context, state) {
                if (state is FavoriteStateSuccess) {
                  return Expanded(
                    child: ListView.builder(
                        itemCount: state.favoritList.length,
                        itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(bottom: 22),
                              child: FavoritePageListViewItem(
                                object: state.favoritList[index],
                                index: index,
                              ),
                            )),
                  );
                }
                return Center(child: Text('There is no Favorit item'));
              },
            )
          ],
        ),
      ),
    );
  }
}
