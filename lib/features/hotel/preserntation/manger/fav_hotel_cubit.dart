// import 'package:egyptus/core/utliz/constant.dart';
// import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
// import 'package:egyptus/features/hotel/preserntation/manger/cubit/fav_hotel_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hive/hive.dart';

// class FavHotelCubit extends Cubit<FavHotelState> {
//   FavHotelCubit() : super(FavHotelStateIntial());
//   Box<HotelModel> box = Hive.box<HotelModel>(Constant.favHotel);
//   void addHotelFav({required HotelModel hotelModel}) {
//     box.add(hotelModel);
//   }

//   void loadHotelFav() {
//     List<HotelModel> favHotel = box.values.toList();
//     emit(FavHotelStateSuccess(favHotel: favHotel));
//   }

//   void deletFavHotel({required int index}) {
//     int key = box.keyAt(index);
//     box.delete(key);
//   }
// }
