import 'dart:math' as math;

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/view/driver_rewards_guide.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class Priority extends StatelessWidget {
  const Priority({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      appBar: ScreensAppbar(
        title: 'Your Priority Level'.tr,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: 24,
              ),
              color: Color.fromRGBO(245, 245, 245, 1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Rookie'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 700.0),
                      ],
                    ),
                  ),
                  Gap(12),
                  SizedBox(
                    width: 112,
                    height: 112,
                    child: Image.asset(greyGemBig),
                  ),
                  Gap(17),
                  PointsGauge(currentPoints: 0),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: const Border(
                        top: BorderSide(
                          width: 1,
                          color: Color(0xFF18C4B8),
                        ),
                      ),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    padding: EdgeInsets.only(
                        top: 24, left: 16, right: 16, bottom: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your Rookie benefits',
                          style: TextStyle(
                            color: const Color(0xFF18C4B8),
                            fontSize: 16,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                        Gap(24),
                        DottedList(
                          items: [
                            "Access to the Uprides platform",
                            "In-app help center",
                            "Weekly earnings summary",
                          ],
                        ),
                        Gap(32),
                        Center(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 23.0),
                            child: FilledButton(
                              style: FilledButton.styleFrom(
                                fixedSize: Size(Get.width, 40),
                                backgroundColor:
                                    Color.fromRGBO(24, 196, 184, 0.18),
                              ),
                              onPressed: () {
                                Get.to(() => DriverRewardsGuide());
                              },
                              child: Text(
                                'How to earn points'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Gap(56),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(thumbsPriority),
                            Gap(8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rookie Benefits'.tr,
                                  style: TextStyle(
                                    color: Colors.black.withValues(alpha: 153),
                                    fontSize: 18,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Text(
                                    '150 points'.tr,
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Gap(16),
                        DottedListGrey(
                          items: [
                            "Access to the Uprides platform",
                            "In-app help center",
                            "Weekly earnings summary",
                          ],
                        ),
                        Gap(16),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lock,
                              color: Color.fromRGBO(0, 0, 0, 0.6),
                              size: 24,
                            ),
                            Gap(8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Roadster Benefits'.tr,
                                  style: TextStyle(
                                    color: Colors.black.withValues(alpha: 153),
                                    fontSize: 18,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Text(
                                    '500 points'.tr,
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Gap(16),
                        DottedListGrey(
                          items: [
                            'Rookie benefits, plus',
                            '\$20 monthly bonus',
                            'Driver badge',
                            'Priority in - app support',
                            'Monthly fuel discount card (e.g, \$0.05/L off)',
                          ],
                        ),
                        Gap(24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lock,
                              color: Color.fromRGBO(0, 0, 0, 0.6),
                              size: 24,
                            ),
                            Gap(8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Trailblazer Benefits'.tr,
                                  style: TextStyle(
                                    color: Colors.black.withValues(alpha: 153),
                                    fontSize: 18,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Text(
                                    '1000 points',
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Gap(16),
                        DottedListGrey(
                          items: [
                            'Roadster benefits, plus',
                            '\$150/month bonus for weekly targets',
                            'Bold Miles (Loyalty Points)',
                            'Priority access to surge zones',
                            'Access to training materials',
                          ],
                        ),
                        Gap(24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lock,
                              color: Color.fromRGBO(0, 0, 0, 0.6),
                              size: 24,
                            ),
                            Gap(8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Master Driver'.tr,
                                  style: TextStyle(
                                    color: Colors.black.withValues(alpha: 153),
                                    fontSize: 18,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Text(
                                    '2000 points'.tr,
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Gap(16),
                        DottedListGrey(
                          items: [
                            'Trailblazer benefits, plus',
                            '\$300/month bonus',
                            'Early access to ride features (Bold Premium, etc)',
                            'Premium phone support',
                            'Invite to quarterly driver roundtables',
                          ],
                        ),
                        Gap(24),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.lock,
                              color: Color.fromRGBO(0, 0, 0, 0.6),
                              size: 24,
                            ),
                            Gap(8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Legend'.tr,
                                  style: TextStyle(
                                    color: Colors.black.withValues(alpha: 153),
                                    fontSize: 18,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Text(
                                    '+3500 points'.tr,
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Gap(16),
                        DottedListGrey(
                          items: [
                            'Master driver benefits, plus',
                            '\$500/month bonus',
                            'Exclusive surge priority',
                            'Free annual health check',
                            'VIP invites to Bold events',
                            'Uprides - branded gear',
                            'Featured driver recognition in - app',
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DottedListGrey extends StatelessWidget {
  final List<String> items;

  const DottedListGrey({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 6),
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromRGBO(119, 119, 119, 1),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.tr,
                  style: TextStyle(
                    color: const Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class DottedList extends StatelessWidget {
  final List<String> items;

  const DottedList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 6),
                width: 4,
                height: 4,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  item.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class PointsGauge extends StatelessWidget {
  final double currentPoints;
  final double maxPoints;

  const PointsGauge({
    super.key,
    required this.currentPoints,
    this.maxPoints = 500,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = currentPoints / maxPoints;

    return SizedBox(
      height: 140,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Base arc
          CustomPaint(
            size: const Size(150, 100),
            painter: _GaugePainter(percentage),
          ),
          // Center Text
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                currentPoints.toStringAsFixed(0),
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
                style: TextStyle(
                  color: const Color(0xFF777777),
                  fontSize: 12,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: 70,
            top: 30,
            child: Row(
              children: [
                Text(
                  'Rookie'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 12,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
                Gap(1),
                SvgPicture.asset(arrowPriority),
              ],
            ),
          ),
          // Next label
          Positioned(
            right: 20,
            top: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Next'.tr,
                  style: TextStyle(
                    color: const Color(0xFFBBBBBB),
                    fontSize: 10,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
                Gap(2),
                Row(
                  children: [
                    SvgPicture.asset(leftArrowPriority),
                    Gap(1),
                    Text(
                      '500 – Roadster'.tr,
                      style: TextStyle(
                        color: const Color(0xFFBBBBBB),
                        fontSize: 12,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GaugePainter extends CustomPainter {
  final double percentage;

  _GaugePainter(this.percentage);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint basePaint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 20
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Paint progressPaint = Paint()
      ..color = Colors.lightBlueAccent
      ..strokeWidth = 20
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final Rect arcRect = Rect.fromCircle(
      center: Offset(size.width / 2, size.height / 2),
      radius: size.width / 2 - 20,
    );

    const double startAngle = math.pi;
    const double sweepAngle = math.pi;

    // Draw base arc
    canvas.drawArc(arcRect, startAngle, sweepAngle, false, basePaint);

    // Draw progress arc
    canvas.drawArc(
      arcRect,
      startAngle,
      sweepAngle * percentage.clamp(0, 1),
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
