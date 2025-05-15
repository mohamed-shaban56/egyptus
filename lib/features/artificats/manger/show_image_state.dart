abstract class ShowImageState {}

class ShowImageInitial extends ShowImageState {}

class ShowImageSuccess extends ShowImageState {
  String image;
  ShowImageSuccess({required this.image});
}
