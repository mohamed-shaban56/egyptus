import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';

import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_cubit.dart';
import 'package:egyptus/features/hotel/preserntation/manger/cubit/hotel_state.dart';

import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_search_widget.dart';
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
  bool togle = false;
  void toggle() {
    setState(() {
      togle = !togle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Hotels',
          style: AppStyles.poppinsSemiBold32,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(onPressed: toggle, icon: Icon(Icons.sort)),
            Row(
              children: [
                TextButton(
                    onPressed: () {
                      BlocProvider.of<HotelCubit>(context).getMaxRate();
                    },
                    child: AnimatedDefaultTextStyle(
                        style: AppStyles.poppinsSemiBold16.copyWith(
                            color: togle ? Constant.mainColor : Colors.white,
                            fontSize: 14),
                        duration: Duration(seconds: 2),
                        child: Text('Max Rate'))),
                TextButton(
                    onPressed: () {
                      BlocProvider.of<HotelCubit>(context).getMaxPrice();
                    },
                    child: AnimatedDefaultTextStyle(
                        style: AppStyles.poppinsSemiBold16.copyWith(
                            color: togle ? Constant.mainColor : Colors.white,
                            fontSize: 14),
                        duration: Duration(seconds: 2),
                        child: Text('Max Price'))),
                TextButton(
                    onPressed: () {
                      BlocProvider.of<HotelCubit>(context).getMinimomPrice();
                    },
                    child: AnimatedDefaultTextStyle(
                        style: AppStyles.poppinsSemiBold16.copyWith(
                            color: togle ? Constant.mainColor : Colors.white,
                            fontSize: 14),
                        duration: Duration(seconds: 2),
                        child: Text('Minimum Rate'))),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            HotelSearchWidget(),
            SizedBox(
              height: 20,
            ),
            BlocConsumer<HotelCubit, HotelState>(
              listener: (context, state) {
                if (state is HotelStateFailure) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.errorMessege)));
                }
              },
              builder: (context, state) {
                if (state is HotelStateSuccess) {
                  return Expanded(
                    child: ListView.builder(
                        itemCount: state.hotelData.length,
                        itemBuilder: (context, index) => Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: HotelPageItem(
                                hotelModel: state.hotelData[index],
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
    );
  }
}
