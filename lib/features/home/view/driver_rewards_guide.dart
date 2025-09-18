import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class DriverRewardsGuide extends StatelessWidget {
  const DriverRewardsGuide({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(245, 245, 245, 1),
      appBar: ScreensAppbar(
        title: 'Driver Rewards Guide'.tr,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🎯  Earning Uprides Points'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(8),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
                      child: Text(
                        'Every action you take on the road counts. here’s how to grow your points and climd the ranks:'
                            .tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                    Gap(16),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Action'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                        Text(
                          'Points'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '🚙  Completed Weekly Ride Challenge Completed'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '+1',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '⭐️  5-Star Ratings (after completing 20% of \n       your weekly challenge)'
                              .tr,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '+2',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '❌  ',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 10,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: 'Driver Cancellation'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 12,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          '-10',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '⏱️  Late Arrival'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '-15',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '💤  Inactivity Penalty'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '-7 per day',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '📆  Monthly Reset'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(12),
                    Text(
                      'Your points reset on the 1st day of each month to ensure a fair playing field and fresh opportunity for all.'
                          .tr,
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        fontSize: 12,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    Gap(12),
                    Text(
                      'Points earned this month: 500'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(4),
                    Text(
                      'Next reset: 1 April 2025'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🏆  Your Level & Validity'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Your current level'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          'Trailblazer'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Valid until'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '31 April, 2025',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 14,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Text(
                      'Levels are recalculated monthly based on your points and performance. Missing targets may lead to a drop in rank.',
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        fontSize: 12,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '📈  How to Maintain or Upgrade Your Level'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(12),
                    Text(
                      'To Keep or climb to a new level, reach the required.'.tr,
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        fontSize: 12,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    Gap(12),
                    Text(
                      'Points'.tr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(4),
                    Text(
                      '5 - Star Ratings'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(4),
                    Text(
                      'Low Cancellation Rate'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Gap(24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🧭  Driver Journey Levels'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(8),
                    Text(
                      'Stay active to protect your level and unlock bigger rewards.'
                          .tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    Gap(16),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Level'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                        Text(
                          'Points'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                        Text(
                          'Max Cancellation %'.tr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 13,
                              height: 13,
                              child: Image.asset(greyGemBig),
                            ),
                            Gap(4),
                            Text(
                              'Rookie',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF777777),
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '0 - 150',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '<20%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 13,
                              height: 13,
                              child: Image.asset(gemImage),
                            ),
                            Gap(4),
                            Text(
                              'Roadster',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF777777),
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '150 - 500',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '<20%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 13,
                              height: 13,
                              child: SvgPicture.asset(orangeGem),
                            ),
                            Gap(4),
                            Text(
                              'Trailblazer',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF777777),
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '500 - 1000',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '<10%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 13,
                              height: 13,
                              child: SvgPicture.asset(purpleGem),
                            ),
                            Gap(4),
                            Text(
                              'Master Driver',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF777777),
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '1000 - 2000',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '<5%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(26),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SizedBox(
                              width: 13,
                              height: 13,
                              child: SvgPicture.asset(darkBlueGem),
                            ),
                            Gap(4),
                            Text(
                              'Legend',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: const Color(0xFF777777),
                                fontSize: 12,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Text(
                          '+3500',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Text(
                          '<2%',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF777777),
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(24),
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🎁  Perks by Level',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Level',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                        Text(
                          'Exclusive Perks',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 700.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Rookie',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                        Text(
                          'Platform access, basic support',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Roadster',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                        Text(
                          '\$20 bonus, fuel discounts, profile badge',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Trailblazer',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                        Text(
                          '\$150 bonus, surge priority, free yearly inspection',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Master Driver',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                        Text(
                          '\$300 bonus, early access to new features,\ninvite-only events',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Gap(12),
                    Divider(),
                    Gap(12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Legend',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                        Text(
                          '\$500 bonus, Uprides merch pack, wellness check,\n VIP spotlight in the app',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 12,
                            fontFamily: 'Red Hat Display',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Gap(16),
              Text(
                'Report an Issue',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF18C4B8),
                  fontSize: 16,
                  fontFamily: 'Red Hat Display',
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: const Color(0xFF18C4B8),
                ),
              ),
              Gap(16),
            ],
          ),
        ),
      ),
    );
  }
}
