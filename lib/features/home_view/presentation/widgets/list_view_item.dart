import 'dart:developer';
import 'package:egyptus/features/home_view/presentation/manger/cubit/home_view_cubit.dart';
import 'package:egyptus/features/home_view/presentation/manger/cubit/home_view_state.dart';
import 'package:egyptus/features/home_view/presentation/widgets/build_list_view_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListViewItems extends StatefulWidget {
  ListViewItems({
    super.key,
  });

  @override
  State<ListViewItems> createState() => _ListViewItemsState();
}

class _ListViewItemsState extends State<ListViewItems> {
  bool flag = false;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                  onPressed: () {
                    setState(() {
                      flag = !flag;
                    });
                  },
                  child: Text(
                    'See all',
                    style: TextStyle(fontSize: 16),
                  )),
            ],
          ),
          BlocBuilder<HomeViewCubit, HomeViewState>(
            builder: (BuildContext context, HomeViewState state) {
              if (state is HomeViewSuccessState) {
                log('home item length is ${state.homeItem.length}');

                return Expanded(
                  child: GridView.builder(
                      padding: EdgeInsets.all(0),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 15),
                      itemCount: state.homeItem.length,
                      itemBuilder: (context, index) => buildListViewItem(
                            homeModel: state.homeItem[index],
                          )),
                );
              }
              return Center(
                child: CircularProgressIndicator(),
              );
            },
          ),
        ],
      ),
    );
  }
}
