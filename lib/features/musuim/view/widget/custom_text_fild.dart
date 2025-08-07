import 'package:egyptus/core/utliz/build_outlin_border.dart';
import 'package:egyptus/features/musuim/manger/cubit/musum_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomTextFild extends StatelessWidget {
  const CustomTextFild({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        style: TextStyle(fontSize: 16, color: Colors.white),
        onChanged: (data) {
          BlocProvider.of<MusumCubit>(context).getMusumData(data);
        },
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 13),
          filled: true,
          fillColor: Colors.white,
          suffixIcon: Icon(Icons.search),
          hintText: 'Look for museums',
          border: buildOutlineBorder(),
          enabledBorder: buildOutlineBorder(),
          focusedBorder: buildOutlineBorder(),
        ),
      ),
    );
  }
}
