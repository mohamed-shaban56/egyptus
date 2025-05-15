import 'package:egyptus/features/home_view/presentation/manger/cubit/home_view_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeSearchWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (data) {
        BlocProvider.of<HomeViewCubit>(context).getHomeItem(data);
      },
      decoration: InputDecoration(
        fillColor: Colors.white,
        filled: true,
        prefixIcon: Icon(Icons.search),
        hintText: 'Search for a tourist attraction',
        border: buildOutlineiputBorder(),
        focusedBorder: buildOutlineiputBorder(),
        enabledBorder: buildOutlineiputBorder(),
      ),
    );
  }

  OutlineInputBorder buildOutlineiputBorder() => OutlineInputBorder(
        borderSide: BorderSide(color: Colors.white),
        borderRadius: BorderRadius.circular(25),
      );
}
