import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ReferralSuccessView extends StatelessWidget {
  const ReferralSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(sosSuccess),
                  Gap(32),
                  Text(
                    'Referral added successfully'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF18C4B8),
                      fontSize: 24,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 600),
                      ],
                    ),
                  ),
                  Gap(8),
                  Text(
                    'You and your invitee will get the reward after they accept their first ride.'
                        .tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF777777),
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            FilledButton(
              onPressed: () {
                Get.until((route) =>
                    route.settings.name == '/HomeBottomNavigationView');
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 56),
              ),
              child: Text('Go Home'.tr),
            ),
            Gap(10),
          ],
        ),
      ),
    );
  }
}
