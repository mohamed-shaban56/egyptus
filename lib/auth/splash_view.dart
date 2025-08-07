import 'dart:async';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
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
    opcity = Tween<double>(begin: 0.0, end: 0.9).animate(
        CurvedAnimation(parent: animationController, curve: Curves.linear));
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
    super.dispose();
    animationController.dispose();
    timer.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(),
            FadeTransition(
              opacity: opcity,
              child: Image.asset(
                ImageAssets.appLogo,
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
                color: Colors.black,
                backgroundColor: Colors.white,
                minHeight: 8,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              "${(progress * 100).toInt()}%  Loading",
              style: AppStyles.poppinsBold16.copyWith(color: Colors.black),
            ),
            SizedBox(
              height: 50,
            )
          ],
        ));
  }
}
