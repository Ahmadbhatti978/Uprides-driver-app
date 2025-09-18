import 'dart:ui';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class NoInternetView extends StatelessWidget {
  const NoInternetView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(noInternetImage),
            Gap(32),
            Text(
              'No Internet Connection'.tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: 24,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 600.0),
                ],
              ),
            ),
            Gap(4),
            Text(
              'You’re not connected to the internet.Please check your connection and try again.'
                  .tr,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF535862),
                fontSize: 14,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 400.0),
                ],
              ),
            ),
            Gap(60),
            FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 56),
              ),
              child: Text(
                'Try again'.tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
