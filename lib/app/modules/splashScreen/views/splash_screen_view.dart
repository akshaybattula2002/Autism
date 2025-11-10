import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    print('SplashView controller is: ${controller.runtimeType}');
    return Stack(
      children: [
        Container(
          // decoration: BoxDecoration(
          //   gradient: LinearGradient(
          //     colors: [Colors.blue.shade100, Colors.orange.shade50],
          //     begin: Alignment.topLeft,
          //     end: Alignment.centerRight,
          //   ),
          // ),
        ),
        Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/newApplogo.png', scale: 1.0),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
