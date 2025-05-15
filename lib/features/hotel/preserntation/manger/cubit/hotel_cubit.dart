import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/data/services/hotel_services.dart';
import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HotelCubit extends Cubit<HotelState> {
  HotelCubit() : super(HotelStateInitial());
  void getHotelData([
    String? keyword,
    String? minRate,
    String? maxRate,
    String? minPrice,
    String? maxPrice,
  ]) async {
    emit(HotelStateLoading());
    try {
      List<HotelModel> hotelData = await HotelServices().getHotelData();
      List<HotelModel> filterData;
      if (keyword == null || keyword.trim().isEmpty) {
        filterData = hotelData;
      } else {
        filterData = hotelData
            .where((item) =>
                item.name.toLowerCase().startsWith(keyword.toLowerCase()))
            .toList();
      }

      // if (minRate != null) {
      //   double minRate = 4;
      //   filterData = filterData.where((item) => item.rate < minRate).toList();
      // }

      // if (maxRate != null) {
      //   double maxRated = double.parse(maxRate);
      //   filterData = filterData.where((item) => item.rate > maxRated).toList();
      // }

      // if (maxPrice != null) {
      //   int maxPrice = 700;
      //   filterData = filterData.where((item) => item.price > maxPrice).toList();
      // }

      // if (minPrice != null) {
      //   int minPrice = 700;
      //   filterData = filterData.where((item) => item.price < minPrice).toList();
      // }

      emit(HotelStateSuccess(hotelData: filterData));
    } catch (e) {
      emit(HotelStateFailure(errorMessege: e.toString()));
    }
  }

  void getMaxRate() async {
    emit(HotelStateLoading());
    try {
      List<HotelModel> hotelData = await HotelServices().getHotelData();
      List<HotelModel> filterData;

      filterData = hotelData.where((item) => item.rate >= 4).toList();

      emit(HotelStateSuccess(hotelData: filterData));
    } catch (e) {
      emit(HotelStateFailure(errorMessege: e.toString()));
    }
  }

  void getMaxPrice() async {
    emit(HotelStateLoading());
    try {
      List<HotelModel> hotelData = await HotelServices().getHotelData();
      List<HotelModel> filterData;

      filterData = hotelData.where((item) => item.price > 7000).toList();

      emit(HotelStateSuccess(hotelData: filterData));
    } catch (e) {
      emit(HotelStateFailure(errorMessege: e.toString()));
    }
  }

  void getMinimomPrice() async {
    emit(HotelStateLoading());
    try {
      List<HotelModel> hotelData = await HotelServices().getHotelData();
      List<HotelModel> filterData;

      filterData = hotelData.where((item) => item.price <= 7000).toList();

      emit(HotelStateSuccess(hotelData: filterData));
    } catch (e) {
      emit(HotelStateFailure(errorMessege: e.toString()));
    }
  }
}
