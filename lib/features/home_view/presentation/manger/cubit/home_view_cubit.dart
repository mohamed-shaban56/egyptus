import 'package:egyptus/features/home_view/data/home_model.dart';
import 'package:egyptus/features/home_view/presentation/manger/cubit/home_view_state.dart';
import 'package:egyptus/features/home_view/presentation/widgets/home_image_list.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewCubit extends Cubit<HomeViewState> {
  HomeViewCubit() : super(HomeViewSuccessIntial());
  List<HomeModel> filterHomeItem = [];
  void getHomeItem([String? keyword]) {
    emit(HomeViewSuccessLoading());

    if (keyword != null) {
      filterHomeItem = allhomeItemData
          .where((item) =>
              item.title.toLowerCase().startsWith(keyword.toLowerCase()))
          .toList();
    } else {
      filterHomeItem = allhomeItemData;
    }
    emit(HomeViewSuccessState(homeItem: filterHomeItem));
  }
}
