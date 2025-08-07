import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:egyptus/features/trips/presentation/manger/cubit/add_review_cubit.dart';
import 'package:egyptus/features/trips/presentation/view/widgets/trip_details_background.dart';
import 'package:egyptus/features/trips/presentation/view/widgets/trip_page_details_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripsDetails extends StatelessWidget {
  const TripsDetails({super.key, required this.tripeModel});
  final TripeModel tripeModel;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddReviewCubit(),
      child: Scaffold(
          body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TripDetailsBackground(tripeModel: tripeModel),
          TripPageInfo(tripeModel: tripeModel)
        ],
      )),
    );
  }
}
