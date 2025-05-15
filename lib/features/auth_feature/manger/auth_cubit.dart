import 'dart:developer';

import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/auth_feature/data/services.dart';
import 'package:egyptus/features/auth_feature/manger/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthStateInitial());
  Map<String, dynamic> response = {};

  signUp(Map<String, dynamic> data) async {
    emit(AuthStateLoading());
    try {
      // if (response.containsKey('status') && response['status'] != 200) {
      //   emit(AuthStateFailure(error: fitchError()));
      // }
      Map<String, dynamic> response = await Services().singnUp(data: data);

      emit(AuthStateSuccess(response: response));
    } catch (e) {
      emit(AuthStateFailure(error: e.toString()));
      log(e.toString());
    }
  }

  String fitchError() {
    if (response.containsKey('errors')) {
      String error = response['errors']
          .entries
          .map((e) => '${e.key}: ${e.value}') // تحويل كل عنصر إلى نص
          .join(', '); // دمج العناصر مع فاصلة
      return error;
    }
    return 'حدث خطا غير معروف';
  }

  Future<void> login(Map<String, dynamic> data) async {
    emit(AuthStateLoading());
    try {
      Map<String, dynamic> response = await Services().login(data: data);
      Box box = Hive.box(Constant.boxName);
      await box.add(response);
      emit(AuthStateSuccess(response: response));
    } catch (e) {
      emit(AuthStateFailure(error: e.toString()));
    }
  }
}
