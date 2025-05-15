import 'package:egyptus/features/artificats/manger/show_image_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ShowImageCubit extends Cubit<ShowImageState> {
  ShowImageCubit() : super(ShowImageInitial());
  getImage(String image) {
    emit(ShowImageSuccess(image: image));
  }
}
