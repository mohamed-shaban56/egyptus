import 'dart:async';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/home_view/presentation/views/home_view.dart';

import 'package:flutter/material.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});
  static const id = 'SplashView';
  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late Animation<double> opcity;
  late AnimationController animationController;
  late Timer timer;
  double progress = 0.0;
  @override
  void initState() {
    super.initState();
    animationController =
        AnimationController(vsync: this, duration: Duration(seconds: 5));
    opcity = Tween<double>(begin: 0.0, end: 0.9).animate(CurvedAnimation(
        parent: animationController, curve: Curves.bounceInOut));
    animationController.forward();
    timer = Timer.periodic(Duration(milliseconds: 100), (time) {
      if (progress < 1) {
        setState(() {
          progress += 0.02;
        });
      } else {
        time.cancel();
      }
    });
    Future.delayed(Duration(seconds: 6), () {
      Navigator.pushNamed(context, HomeView.id);
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    animationController.dispose();
    timer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Constant.mainColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            FadeTransition(
              opacity: opcity,
              child: Image.asset(
                'asset/image/fhfh.png',
                scale: 1,
              ),
            ),
            Spacer(
              flex: 2,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: LinearProgressIndicator(
                value: progress,
                color: Constant.mainColor,
                backgroundColor: Color(0xFFEBD778),
                minHeight: 15,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              "${(progress * 100).toInt()}%",
              style:
                  AppStyles.poppinsRegular14.copyWith(color: Color(0xffEBD778)),
            ),
            SizedBox(
              height: 50,
            )
          ],
        ));
  }
}
