import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_cubit.dart';
import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_state.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_home_header.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_page_filters.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'widget/hotel_page_item.dart';

class HotelPage extends StatefulWidget {
  const HotelPage({super.key});
  static const id = 'HotelPage';

  @override
  State<HotelPage> createState() => _HotelPageState();
}

class _HotelPageState extends State<HotelPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HotelHomeHeader(),
          HomePageFilters(),
          SizedBox(
            height: 10,
          ),
          BlocConsumer<HotelCubit, HotelState>(
            listener: (context, state) {
              if (state is HotelStateFailure) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(state.errorMessege)));
              }
            },
            builder: (context, state) {
              if (state is HotelStateSuccess) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ListView.builder(
                        itemCount: state.hotelData.length,
                        itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(bottom: 25),
                              child: HotelPageItem(
                                hotelModel: state.hotelData[index],
                              ),
                            )),
                  ),
                );
              }
              return Center(
                child: CircularProgressIndicator(),
              );
            },
          )
        ],
      ),
    );
  }
}
