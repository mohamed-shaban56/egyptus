import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/transportation_cubit.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/trasnportation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'trasnportation_category_details_item.dart';

class TransportationCategoryDetails extends StatelessWidget {
  TransportationCategoryDetails({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                  // padding: EdgeInsets.only(top: 20, left: 20),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 27,
                  )),
              SizedBox(
                height: 5,
              ),
              index == 0
                  ? Text(
                      'Related Car',
                      style: AppStyles.poppinsMedum32
                          .copyWith(fontSize: 35, color: Constant.mainColor),
                    )
                  : index == 1
                      ? Text(
                          'Related Biscycle',
                          style: AppStyles.poppinsMedum32.copyWith(
                              fontSize: 35, color: Constant.mainColor),
                        )
                      : Text(
                          'Related Scoter',
                          style: AppStyles.poppinsMedum32.copyWith(
                              fontSize: 35, color: Constant.mainColor),
                        ),
              BlocConsumer<TransportationCubit, TrasnportationState>(
                listener: (context, state) {
                  if (state is TransportationStateFailure) {
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.errorMessege)));
                  }
                },
                builder: (context, state) {
                  if (state is TransportationStateSuccess) {
                    List<TransportationModel> filterData = [];
                    if (index == 0) {
                      filterData = state.transportData
                          .where((item) => item.type.contains('Car'))
                          .toList();
                    } else if (index == 1) {
                      filterData = state.transportData
                          .where((item) => item.type.contains('bicycle'))
                          .toList();
                    } else if (index == 2) {
                      filterData = state.transportData
                          .where((item) => item.type.contains('Scoter'))
                          .toList();
                    }
                    return Expanded(
                      child: ListView.builder(
                          itemCount: filterData.length,
                          itemBuilder: (context, index) => Padding(
                                padding: const EdgeInsets.only(bottom: 25),
                                child: TransportionCategoryDetailsItem(
                                  categotyData: filterData[index],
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
          )),
    );
  }
}
