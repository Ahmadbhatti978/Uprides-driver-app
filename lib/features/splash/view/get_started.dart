import 'package:bold_driver/features/splash/controller/splash_controller.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SplashController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.asset(
                'assets/images/native_splash_new.png',
                width: 260,
                height: 260,
              ),
            ),
          ),

          // Bottom image
          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: Image.asset(
              'assets/images/splash_branding.png',
              height: 42,
            ),
          ),
        ],
      ),
    );
  }
}
