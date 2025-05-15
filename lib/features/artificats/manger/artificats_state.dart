import 'package:egyptus/features/artificats/data/models/artificats_model.dart';

abstract class ArtificatsState {}

class ArtificatsStateSuccess extends ArtificatsState {
  final List<ArtificatsModel> artificatsData;
  ArtificatsStateSuccess({required this.artificatsData});
}

class ArtificatsStateLoading extends ArtificatsState {}

class ArtificatsStateFulure extends ArtificatsState {
  String errorMessege;
  ArtificatsStateFulure({required this.errorMessege});
}

class ArtificatsStateIntial extends ArtificatsState {}

class temp extends ArtificatsState {
  final List<ArtificatsModel> artificatsData;
  temp({required this.artificatsData});
}
