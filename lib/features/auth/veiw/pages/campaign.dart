import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CampaignView extends StatelessWidget {
  const CampaignView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ScreensAppbar(title: 'Promotions'.tr),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Gap(40),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Current bonuses'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 20,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 700.0),
                    ],
                  ),
                ),
                Gap(4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '0.00',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 30,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Icon(Icons.euro),
                    ),
                  ],
                ),
                Gap(16),
                Text(
                  'Bonuses are paid out together with earnings'.tr,
                  style: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
