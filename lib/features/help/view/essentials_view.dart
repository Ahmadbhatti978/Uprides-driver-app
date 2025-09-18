import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EssentialsView extends StatelessWidget {
  const EssentialsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Essentials'.tr),
      body: SingleChildScrollView(
        child: Container(
          padding:
              const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 32),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: const Image(
                  image: AssetImage(essentialsView),
                ),
              ),
              const Gap(8),
              Text(
                'Quick essentials with Uprides'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 37,
                  fontFamily: 'Red Hat Display',
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 700.0),
                  ],
                ),
              ),
              const Gap(16),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text:
                          'We believe in empowering our drivers by offering the best tools, benefits, and opportunities to maximize your earnings while ensuring a safe and efficient driving experience. Here’s a quick look at the key essentials and perks you can enjoy by being part of our cab application platform:\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '1. Verified Customers for Your Safety\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Your safety is our priority. All customers are verified through a secure process to ensure that you can drive with peace of mind. Our platform is designed to create a safe environment for both drivers and riders.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '2. Increased Customer Base for More Rides\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Our extensive customer network ensures that you get more ride requests throughout the day. This means less idle time and more opportunities to earn.\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\n3. Fuel Card for Better Fuel Management\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'We offer an exclusive fuel card to help you manage fuel expenses efficiently. Enjoy discounts at partnered fuel stations, and keep your operational costs low.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '4. Greater Earnings with Transparent Pricing\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Maximize your income with our transparent pricing system. You’ll benefit from fair ride fares, special incentives, and surge pricing during peak hours.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '5. Driver Safety Features\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Our app comes equipped with in-app safety features such as an emergency button, 24/7 support, and GPS tracking to ensure a secure experience on every ride.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '6. Flexible Work Hours\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'You are your own boss! Choose when to work and for how long. Whether you prefer full-time driving or part-time shifts, our platform accommodates your schedule.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '7. Exclusive Rewards and Incentives\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Earn extra with exclusive rewards and incentives. Complete specific ride targets or participate in special promotions to boost your earnings.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '8. Easy-to-Use App Interface\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'Our driver app is designed with simplicity in mind. It offers seamless navigation, easy ride management, and quick access to essential features, making your driving experience hassle-free.\n\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '9. Support for Vehicle Maintenance\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'We care about your vehicle too! Get access to partnered service centres offering discounts on maintenance and repairs.\n'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text: '\n10. Dedicated 24/7 Support\n'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    TextSpan(
                      text:
                          'If you ever need assistance, our dedicated support team is available round the clock to help you with any issues or concerns.'
                              .tr,
                      style: TextStyle(
                        color: Colors.black,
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
              const Gap(40),
              FilledButton(
                onPressed: () {
                  Get.back();
                },
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.size.width, 56),
                ),
                child: Text('Close'.tr),
              )
            ],
          ),
        ),
      ),
    );
  }
}
