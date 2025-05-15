import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/manger/show_image_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'artificats_details_body.dart';

class ArtificatsDetails extends StatelessWidget {
  const ArtificatsDetails({super.key, required this.artificatsModel});
  final ArtificatsModel artificatsModel;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ShowImageCubit(),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                size: 30,
              )),
          actions: [
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.search,
                  size: 30,
                ))
          ],
        ),
        body: ArtificatsDetailsBody(
          artificatsModel: artificatsModel,
        ),
      ),
    );
  }
}
