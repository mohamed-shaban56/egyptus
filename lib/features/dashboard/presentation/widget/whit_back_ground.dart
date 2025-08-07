import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_cubit.dart';
import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_state.dart';
import 'package:egyptus/features/dashboard/presentation/widget/white_back_ground_child.dart';
import 'package:egyptus/features/event/data/model/get_event_booked_model.dart';
import 'package:egyptus/features/guide/data/model/book_guide_model.dart';
import 'package:egyptus/features/transportaion/data/models/booked_transportation_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class whiteBackGround extends StatelessWidget {
  const whiteBackGround({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: MediaQuery.sizeOf(context).height / 1.4,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), topRight: Radius.circular(30))),
        child: BlocConsumer<GetBookedDataCubit, GetBookedDataState>(
          listener: (context, state) {
            if (state is GetBookedDataFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('All Items are deledted')));
            }
          },
          builder: (context, state) {
            if (state is GetBookedDataSuccess) {
              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                child: ListView.builder(
                    itemCount: state.data.length,
                    itemBuilder: (context, index) {
                      final item = state.data[index];
                      if (item is BookedTransportationModel) {
                        return WhiteBackGroundChild(
                          data: state.data[index],
                          id: 1,
                        );
                      } else if (item is BookGuideModel) {
                        return WhiteBackGroundChild(
                          data: state.data[index],
                          id: 2,
                        );
                      } else if (item is GetEventBookedModel) {
                        return WhiteBackGroundChild(
                          data: state.data[index],
                          id: 3,
                        );
                      }
                      return SizedBox.shrink();
                    }),
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
