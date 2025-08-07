import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
// import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/manger/cubit/fav_musuem_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';

class FavoritCubit extends Cubit<FavoriteState> {
  FavoritCubit() : super(FavoriteStateIntial());
  Box<MusumModel> box = Hive.box<MusumModel>(Constant.favMusuem);
  Box<HotelModel> hotelbox = Hive.box<HotelModel>(Constant.favHotel);

  void addFavMusuem({required MusumModel musumModel}) {
    box.add(musumModel);
  }

  void loadFavMusuem() {
    List<MusumModel> favMuseum = box.values.toList();

    emit(FavoriteStateSuccess(favoritList: favMuseum));
  }

  void addHotelFav({required HotelModel hotelModel}) {
    hotelbox.add(hotelModel);
  }

  void loadHotelFav() {
    List<HotelModel> favHotel = hotelbox.values.toList();
    emit(FavoriteStateSuccess(favoritList: favHotel));
  }

  void deleteFavMusuem({required int index}) {
    int key = box.keyAt(index);
    box.delete(key);
  }

  void deleteFavHotel({required int index}) {
    int key = hotelbox.keyAt(index);
    hotelbox.delete(key);
  }
}
