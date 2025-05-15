import 'package:egyptus/features/home_view/data/home_model.dart';

abstract class HomeViewState {}

class HomeViewSuccessState extends HomeViewState {
  List<HomeModel> homeItem = [];
  HomeViewSuccessState({required this.homeItem});
}

class HomeViewSuccessIntial extends HomeViewState {}

class HomeViewSuccessLoading extends HomeViewState {}
