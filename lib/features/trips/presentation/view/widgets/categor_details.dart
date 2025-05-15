import 'package:egyptus/features/trips/presentation/manger/cubit/tripe_cubit.dart';
import 'package:egyptus/features/trips/presentation/manger/cubit/tripe_state.dart';
import 'package:egyptus/features/trips/presentation/view/widgets/category_details_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'category_details_item.dart';

class CategorDetails extends StatelessWidget {
  const CategorDetails({super.key, required this.backgroundimage});
  final String backgroundimage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              CategoryDetailsBackground(
                image: backgroundimage,
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                    height: 30,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20)))),
              )
            ],
          ),
          Expanded(
            child: Column(
              children: [
                SizedBox(
                  height: 20,
                ),
                BlocConsumer<TripeCubit, TripeState>(
                  listener: (context, state) {
                    if (state is TripeStateFailure) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(state.error)));
                    }
                  },
                  builder: (context, state) {
                    if (state is TripeStateSuccess) {
                      return Expanded(
                        child: ListView.builder(
                            padding: EdgeInsets.all(0),
                            itemCount: state.tripInfo.length,
                            itemBuilder: (context, index) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  child: CategoryDetailsItem(
                                    tripeModel: state.tripInfo[index],
                                  ),
                                )),
                      );
                    }
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
