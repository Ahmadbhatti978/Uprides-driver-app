import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class DriverScore extends StatelessWidget {
  const DriverScore({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: ScreensAppbar(title: 'Driver Score'.tr),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Gap(35),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Your Driver Score',
                  style: TextStyle(
                    color: Color(0xFFA7A4A5),
                    fontSize: 20,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 700.0)
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Obx(
                  () => Text(
                    controller.driverAnalytics.value.ratingPercent != 'NaN'
                        ? '${controller.driverAnalytics.value.ratingPercent}%'
                        : '0%',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 28,
                      fontFamily: 'Red Hat Display',
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 700.0)
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const Gap(7),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 5.0),
                      child: Text(
                        'Coaching'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Red Hat Display',
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 600.0)
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Gap(8),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: LinearProgressIndicator(
                          value: 0.95,
                          color: Colors.black,
                        ),
                      ),
                    )
                  ],
                ),
                Gap(8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 5.0),
                      child: Text(
                        '0%',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Red Hat Display',
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Gap(44),
            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Calculated based on your past 100 trips.'.tr,
                  style: TextStyle(
                    color: Color(0xFFA7A4A5),
                    fontSize: 12,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 600.0)
                    ],
                  ),
                ),
                Gap(16),
                SizedBox(
                  child: Text(
                    'Find our more about Prioritisation'.tr,
                    style: TextStyle(
                      color: Color(0xFF18C4B8),
                      fontSize: 12,
                      fontFamily: 'Red Hat Display',
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF18C4B8),
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 600.0)
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const Gap(32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'What reduced my score?'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Red Hat Display',
                      fontVariations: <FontVariation>[
                        FontVariation('wght', 700.0)
                      ],
                    ),
                  ),
                  const Gap(16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(
                      left: 16.0,
                      top: 16.0,
                      right: 12.0,
                      bottom: 10.0,
                    ),
                    decoration: ShapeDecoration(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Rider feedback'.tr,
                          style: TextStyle(
                            color: Color(0xFFA7A4A5),
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 600.0)
                            ],
                          ),
                        ),
                        Gap(8),
                        Text(
                          '% of the last 100 trips with negative rider feedback'
                              .tr,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 600.0)
                            ],
                          ),
                        ),
                        Gap(16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Bad behavior',
                              style: TextStyle(
                                color: Color(0xFFA7A4A5),
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                            Text(
                              '5%',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 600.0)
                                ],
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Gap(34),
            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(thumbsUp),
                const Gap(8),
                Text(
                  'Compliments'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 700.0)
                    ],
                  ),
                ),
                const Gap(8),
                Text(
                  'From your recent passengers'.tr,
                  style: TextStyle(
                    color: Color(0xFFA7A4A5),
                    fontSize: 12,
                    fontFamily: 'Red Hat Display',
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 600.0)
                    ],
                  ),
                ),
              ],
            ),
            const Gap(32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  bottom: 16.0,
                  top: 16.0,
                ),
                width: double.infinity,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '“ Excellent.',
                      style: TextStyle(
                        color: Color(0xFFA7A4A5),
                        fontSize: 12,
                        fontFamily: 'Red Hat Display',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 600),
                        ],
                      ),
                    ),
                    Gap(8),
                    Divider(
                      color: Color(0xffA7A4A5),
                    ),
                    Gap(8),
                    Text(
                      '“ bastante prestative e compressive!',
                      style: TextStyle(
                        color: Color(0xFFA7A4A5),
                        fontSize: 12,
                        fontFamily: 'Red Hat Display',
                        fontVariations: <FontVariation>[
                          FontVariation('wght', 600),
                        ],
                      ),
                    ),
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
