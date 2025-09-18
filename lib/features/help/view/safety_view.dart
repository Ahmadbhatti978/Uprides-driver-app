import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class SafetyView extends StatelessWidget {
  const SafetyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Safety'.tr),
      body: SingleChildScrollView(
        child: Container(
          padding:
              const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 32),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Image(
                  image: AssetImage(safetyView),
                ),
              ),
              const Gap(24),
              Text(
                'Driver Safety Guidelines for a Secure Experience'.tr,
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
                          'Your safety is our top priority. As a driver on our cab application platform, you play a vital role in ensuring that rides are safe and comfortable for both you and your passengers. Here are some essential safety tips to keep in mind:\n\n'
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
                      text: '1. Verify Customer Details\n'.tr,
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
                          'Before starting a ride, ensure that the customer’s name and booking details match those displayed in your app.\n\n'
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
                      text: '2. Follow Traffic Rules\n'.tr,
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
                          'Always adhere to local traffic regulations, including speed limits, traffic lights, and road signs. Safe driving not only keeps you secure but also enhances the passenger experience.\n\n'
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
                      text: '3. Keep Your Vehicle in Good Condition\n'.tr,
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
                          'Regular maintenance and checks of your vehicle are crucial. Ensure brakes, lights, tires, and other essential components are in proper working condition.\n\n'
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
                      text: '4. Be Aware of Your Surroundings\n'.tr,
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
                          'Stay alert at all times. Avoid distractions like mobile phones while driving, and be cautious in unfamiliar areas or at odd hours.\n\n'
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
                      text: '5. Trust Your Instincts\n',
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
                          'If something feels off about a ride or a situation, trust your instincts. You can always cancel a ride or contact our support team if you feel unsafe.\n\n'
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
                      text: '6. Use the In-App Emergency Feature\n'.tr,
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
                          'In case of an emergency, use the in-app emergency button to quickly alert local authorities or our support team.\n\n'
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
                      text: '7. Avoid Confrontations\n'.tr,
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
                          'If a disagreement arises with a customer, stay calm and avoid escalating the situation. Contact our support team for assistance in resolving any disputes.\n\n'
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
                      text: '8. Take Breaks When Needed\n'.tr,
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
                          'Long hours on the road can lead to fatigue. Ensure you take regular breaks to stay fresh and alert.\n'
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
                      text: '\n9. Secure Your Belongings\n'.tr,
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
                          'Keep your personal belongings, as well as any passenger items, safe. If a passenger leaves something behind, report it through the app.\n\n'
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
                      text: '10. Stay Connected\n'.tr,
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
                          'Ensure your phone is charged, and your app is functioning correctly before starting a shift. Staying connected ensures you can receive rides and contact support if needed.\n\nWe are committed to your safety and are here to support you. If you have any concerns or suggestions regarding safety, please don’t hesitate to contact us.\nThank you for being a part of our platform and for prioritizing safety on every ride!'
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
              const Gap(48),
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
