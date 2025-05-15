import 'package:egyptus/features/musuim/data/musum_model.dart';

abstract class MusumState {}

class MusumStateSuccess extends MusumState {
  List<MusumModel> musum;
  MusumStateSuccess({required this.musum});
}

class MusumStateLoading extends MusumState {}

class MusumStateInitial extends MusumState {}

class MusumStateFulure extends MusumState {
  String errorMessege;
  MusumStateFulure({required this.errorMessege});
}
