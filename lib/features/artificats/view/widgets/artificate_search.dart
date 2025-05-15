import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/artificats/manger/artificatc_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArtificateSearch extends StatelessWidget {
  const ArtificateSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        onChanged: (data) {
          BlocProvider.of<ArtificatsCubit>(context).getFixedArtificatsData();
        },
        decoration: InputDecoration(
          hintText: 'search by name',
          hintStyle: TextStyle(color: Constant.mainColor, fontSize: 16),
          border: buildOutineInputBorder(),
          enabledBorder: buildOutineInputBorder(),
          focusedBorder: buildOutineInputBorder(),
        ),
      ),
    );
  }

  OutlineInputBorder buildOutineInputBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: Constant.mainColor));
  }
}
