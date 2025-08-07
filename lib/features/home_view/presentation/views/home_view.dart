import 'package:egyptus/core/utliz/app_styls.dart';

import 'package:egyptus/features/home_view/presentation/manger/cubit/home_view_cubit.dart';
import 'package:egyptus/features/home_view/presentation/widgets/build_curved_navigationBar.dart';
import 'package:egyptus/features/home_view/presentation/widgets/custom_home_drawer.dart';
import 'package:egyptus/features/home_view/presentation/widgets/home_header.dart';
import 'package:egyptus/features/home_view/presentation/widgets/home_search_widget.dart';
import 'package:egyptus/features/home_view/presentation/widgets/list_view_item.dart';
import 'package:egyptus/features/home_view/presentation/widgets/our_services_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  static const id = 'HomeView';
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeViewCubit()..getHomeItem(),
      child: Scaffold(
        key: scaffoldKey,
        drawer: Drawer(
          child: CustomHomeDrawer(),
        ),
        bottomNavigationBar: BuidCurvedNaviagationBar(),
        backgroundColor: Color(0xFFEEEEEE),
        body: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 60,
              ),
              HomeHeader(
                scaffoldKey: scaffoldKey,
              ),
              SizedBox(
                height: 27,
              ),
              HomeSearchWidget(),
              SizedBox(
                height: 20,
              ),
              Text(
                'Recommended for you',
                style: AppStyles.poppinsSemiBold16,
              ),
              SizedBox(
                height: 18,
              ),
              OurServicesWidget(),
              SizedBox(
                height: 10,
              ),
              ListViewItems()
            ],
          ),
        ),
      ),
    );
  }
}
