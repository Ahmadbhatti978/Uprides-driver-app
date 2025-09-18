import 'dart:developer';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CurrentEarning extends StatelessWidget {
  const CurrentEarning({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final weekRange = getCurrentWeekRange();
      homeController.fromDate.value = weekRange[0];
      homeController.toDate.value = weekRange[1];
      homeController.fromDate.refresh();
      homeController.toDate.refresh();
      homeController.getDriverAnalytics(
          homeController.fromDate.value, homeController.toDate.value);
      homeController.getDriverAnalyticsGraph();
    });

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: ScreensAppbar(
        title: 'Total Earnings'.tr,
        showBackArrow: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(28),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Obx(
                    () => SizedBox(
                      width: 260,
                      height: 260,
                      child: CircularPercentIndicator(
                        lineWidth: 28,
                        reverse: true,
                        radius: 110.0,
                        percent: (homeController.newDriverAnalytics.value.data
                                        ?.weeklySummary?.totalTrips ??
                                    0) >
                                0
                            ? (homeController.newDriverAnalytics.value.data
                                        ?.weeklySummary?.totalAccepted ??
                                    0) /
                                (homeController.newDriverAnalytics.value.data
                                        ?.weeklySummary?.totalTrips ??
                                    0)
                            : 0.0,
                        backgroundColor: const Color.fromRGBO(230, 230, 230, 1),
                        progressColor: const Color.fromRGBO(24, 196, 184, 1),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Obx(
                        () => Text(
                          '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(2) ?? '0.00'}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 24,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        'Your earnings'.tr,
                        style: TextStyle(
                          color: const Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const Gap(13),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(verifiedIcon),
                Gap(8),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Plan: Subscription ',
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
                        text: '✓',
                        style: TextStyle(
                          color: const Color(0xFF18C4B8),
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
            Gap(4),
            Center(
              child: GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    context: Get.context!,
                    isDismissible: false,
                    isScrollControlled: true, // optional
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (_) => const MyBottomSheetWidget(),
                  );
                },
                child: Text(
                  'Show breakdown'.tr,
                  style: TextStyle(
                    color: Colorx.primary,
                    fontSize: 16,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
              ),
            ),
            Gap(12),
            Divider(
              color: Color.fromRGBO(238, 238, 238, 1),
            ),
            Gap(32),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Select date type:'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                      Gap(12),
                      Flexible(
                        child: GestureDetector(
                          onTap: () {
                            showModalBottomSheet(
                              context: Get.context!,
                              isDismissible: false,
                              isScrollControlled: true, // optional
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(20)),
                              ),
                              builder: (_) => const MyBottomSheetWidget(),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: ShapeDecoration(
                              color: const Color(0xFFF2F2F2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              shadows: [
                                BoxShadow(
                                  offset: Offset(0, 2),
                                  color: Color.fromRGBO(209, 209, 209, 1),
                                  blurStyle: BlurStyle.outer,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              spacing: 8,
                              children: [
                                Obx(
                                  () => Flexible(
                                    child: Text(
                                      homeController.selectedTab.value.tr,
                                      overflow: TextOverflow.ellipsis,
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
                                  ),
                                ),
                                SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: Image.asset(
                                    downArrow,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(21),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    decoration: ShapeDecoration(
                      color: const Color(0xFFEEEEEE),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(
                                () => Text(
                                  '${homeController.selectedTab.value ?? 'Weekly'} performance',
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
                              Gap(8),
                              Obx(
                                () => Text(
                                  homeController.getWeeklyPerformanceRating(
                                      homeController
                                              .newDriverAnalytics
                                              .value
                                              .data
                                              ?.weeklySummary
                                              ?.totalAccepted ??
                                          0,
                                      homeController
                                              .newDriverAnalytics
                                              .value
                                              .data
                                              ?.weeklySummary
                                              ?.totalTrips ??
                                          0),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 20,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Total Trips',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 400.0),
                                      ],
                                    ),
                                  ),
                                  Gap(12),
                                  Obx(
                                    () => Text(
                                      '${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalTrips ?? '0'}',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Gap(12),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    'Accepted Trips',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 400.0),
                                      ],
                                    ),
                                  ),
                                  Gap(12),
                                  Obx(
                                    () => Text(
                                      '${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalAccepted ?? '0'}',
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 20,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 700.0),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Gap(24),
                  Text(
                    'Performance graph'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 600.0),
                      ],
                    ),
                  ),
                  Gap(24),
                  Obx(
                    () {
                      return WeeklyChartNew(
                        labels: homeController
                                .earningGraphData.value.data?.labels ??
                            [],
                        currentWeek: homeController
                                .earningGraphData.value.data?.currentWeek ??
                            [],
                        previousWeek: homeController
                                .earningGraphData.value.data?.previousWeek ??
                            [],
                      );
                    },
                  ),
                  Gap(20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MyBottomSheetWidget extends StatelessWidget {
  const MyBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Earnings Breakdown'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Get.back(),
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: Icon(
                    Icons.close,
                    color: Color.fromRGBO(119, 119, 119, 1),
                  ),
                ),
              ),
            ],
          ),
          Gap(40),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        homeController.selectedTab.value = 'Daily';
                        homeController.selectedTab.refresh();
                        homeController.fromDate.value = DateTime.now();
                        homeController.fromDate.refresh();
                        homeController.toDate.value = DateTime.now();
                        homeController.toDate.refresh();
                        await homeController.getDriverAnalytics(
                            homeController.fromDate.value,
                            homeController.toDate.value);
                      },
                      child: Text(
                        'Daily'.tr,
                        style: TextStyle(
                          color: homeController.selectedTab.value == 'Daily'
                              ? Colors.black
                              : const Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation(
                                'wght',
                                homeController.selectedTab.value == 'Daily'
                                    ? 600.0
                                    : 400.0),
                          ],
                        ),
                      ),
                    ),
                    if (homeController.selectedTab.value == 'Daily')
                      SvgPicture.asset(tabLine)
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        homeController.selectedTab.value = 'Weekly';
                        homeController.selectedTab.refresh();
                        final weekRange = getCurrentWeekRange();
                        homeController.fromDate.value = weekRange[0];
                        homeController.fromDate.refresh();
                        homeController.toDate.value = weekRange[1];
                        homeController.toDate.refresh();
                        await homeController.getDriverAnalytics(
                            homeController.fromDate.value,
                            homeController.toDate.value);
                      },
                      child: Text(
                        'Weekly'.tr,
                        style: TextStyle(
                          color: homeController.selectedTab.value == 'Weekly'
                              ? Colors.black
                              : const Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation(
                                'wght',
                                homeController.selectedTab.value == 'Weekly'
                                    ? 600.0
                                    : 400.0),
                          ],
                        ),
                      ),
                    ),
                    if (homeController.selectedTab.value == 'Weekly')
                      SvgPicture.asset(tabLine)
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () async {
                        homeController.selectedTab.value = 'Monthly';
                        homeController.selectedTab.refresh();
                        final monthRange = getCurrentMonthRange();
                        homeController.fromDate.value = monthRange[0];
                        homeController.fromDate.refresh();
                        homeController.toDate.value = monthRange[1];
                        homeController.toDate.refresh();
                        await homeController.getDriverAnalytics(
                            homeController.fromDate.value,
                            homeController.toDate.value);
                      },
                      child: Text(
                        'Monthly'.tr,
                        style: TextStyle(
                          color: homeController.selectedTab.value == 'Monthly'
                              ? Colors.black
                              : const Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation(
                                'wght',
                                homeController.selectedTab.value == 'Monthly'
                                    ? 600.0
                                    : 400.0),
                          ],
                        ),
                      ),
                    ),
                    if (homeController.selectedTab.value == 'Monthly')
                      SvgPicture.asset(tabLine)
                  ],
                ),
              ],
            ),
          ),
          Gap(16),
          Divider(
            color: Color.fromRGBO(238, 238, 238, 1),
          ),
          Gap(24),
          Obx(
            () => homeController.selectedTab.value == 'Daily'
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            homeController.formatToMonthDayYear(
                                homeController.fromDate.value),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 600.0),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              final pickedDate = await showCustomDatePicker(
                                  Get.context!, homeController.fromDate.value);
                              if (pickedDate != null) {
                                homeController.fromDate.value = pickedDate;
                                homeController.fromDate.refresh();
                                homeController.toDate.value = pickedDate;
                                homeController.toDate.refresh();
                                await homeController.getDriverAnalytics(
                                    pickedDate, pickedDate);
                              }
                            },
                            child: Row(
                              children: [
                                SvgPicture.asset(
                                  calendar,
                                  color: Color.fromRGBO(71, 71, 71, 1),
                                ),
                                Gap(8),
                                Text(
                                  'Select date'.tr,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: const Color(0xFF474747),
                                    fontSize: 12,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 600.0),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Gap(40),
                      // TODO: commented because we don't have values for now
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text(
                      //       'Income'.tr,
                      //       textAlign: TextAlign.center,
                      //       style: TextStyle(
                      //         color: Colors.black,
                      //         fontSize: 16,
                      //         fontFamily: 'Open',
                      //         fontVariations: [
                      //           FontVariation('wght', 600.0),
                      //         ],
                      //       ),
                      //     ),
                      //     Row(
                      //       children: [
                      //         Text(
                      //           '8.2 €',
                      //           style: TextStyle(
                      //             color: Colors.black,
                      //             fontSize: 16,
                      //             fontFamily: 'Open',
                      //             fontVariations: [
                      //               FontVariation('wght', 600.0),
                      //             ],
                      //           ),
                      //         ),
                      //       ],
                      //     )
                      //   ],
                      // ),
                      // Gap(12),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //   children: [
                      //     Text(
                      //       'In app payment'.tr,
                      //       style: TextStyle(
                      //         color: const Color(0xFF777777),
                      //         fontSize: 14,
                      //         fontFamily: 'Open',
                      //         fontVariations: [
                      //           FontVariation('wght', 400.0),
                      //         ],
                      //       ),
                      //     ),
                      //     Text(
                      //       '+8.2 €',
                      //       style: TextStyle(
                      //         color: const Color(0xFF777777),
                      //         fontSize: 16,
                      //         fontFamily: 'Open',
                      //         fontVariations: [
                      //           FontVariation('wght', 600.0),
                      //         ],
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // Gap(12),
                      // Obx(
                      //   () => homeController.dailyBreakdown.value == false
                      //       ? GestureDetector(
                      //           onTap: () =>
                      //               homeController.dailyBreakdown.value = true,
                      //           child: Text(
                      //             'View breakdown'.tr,
                      //             style: TextStyle(
                      //               color: const Color(0xFF777777),
                      //               fontSize: 10,
                      //               fontFamily: 'Open',
                      //               fontVariations: [
                      //                 FontVariation('wght', 400.0),
                      //               ],
                      //               decoration: TextDecoration.underline,
                      //               decorationColor: const Color(0xFF777777),
                      //             ),
                      //           ),
                      //         )
                      //       : Column(
                      //           crossAxisAlignment: CrossAxisAlignment.start,
                      //           children: [
                      //             Row(
                      //               mainAxisAlignment:
                      //                   MainAxisAlignment.spaceBetween,
                      //               children: [
                      //                 Text(
                      //                   'Tips'.tr,
                      //                   style: TextStyle(
                      //                     color: const Color(0xFF777777),
                      //                     fontSize: 14,
                      //                     fontFamily: 'Open',
                      //                     fontVariations: [
                      //                       FontVariation('wght', 400.0),
                      //                     ],
                      //                   ),
                      //                 ),
                      //                 Text(
                      //                   '+8.2 €',
                      //                   style: TextStyle(
                      //                     color: const Color(0xFF777777),
                      //                     fontSize: 16,
                      //                     fontFamily: 'Open',
                      //                     fontVariations: [
                      //                       FontVariation('wght', 600.0),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //             Gap(12),
                      //             Row(
                      //               mainAxisAlignment:
                      //                   MainAxisAlignment.spaceBetween,
                      //               children: [
                      //                 Text(
                      //                   'Toll Road'.tr,
                      //                   style: TextStyle(
                      //                     color: const Color(0xFF777777),
                      //                     fontSize: 14,
                      //                     fontFamily: 'Open',
                      //                     fontVariations: [
                      //                       FontVariation('wght', 400.0),
                      //                     ],
                      //                   ),
                      //                 ),
                      //                 Text(
                      //                   '+8.2 €',
                      //                   style: TextStyle(
                      //                     color: const Color(0xFF777777),
                      //                     fontSize: 16,
                      //                     fontFamily: 'Open',
                      //                     fontVariations: [
                      //                       FontVariation('wght', 600.0),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //             Gap(12),
                      //             Row(
                      //               mainAxisAlignment:
                      //                   MainAxisAlignment.spaceBetween,
                      //               children: [
                      //                 Text(
                      //                   'Booking fee'.tr,
                      //                   style: TextStyle(
                      //                     color: const Color(0xFF777777),
                      //                     fontSize: 14,
                      //                     fontFamily: 'Open',
                      //                     fontVariations: [
                      //                       FontVariation('wght', 400.0),
                      //                     ],
                      //                   ),
                      //                 ),
                      //                 Text(
                      //                   '+8.2 €',
                      //                   style: TextStyle(
                      //                     color: const Color(0xFF777777),
                      //                     fontSize: 16,
                      //                     fontFamily: 'Open',
                      //                     fontVariations: [
                      //                       FontVariation('wght', 600.0),
                      //                     ],
                      //                   ),
                      //                 ),
                      //               ],
                      //             ),
                      //             Gap(12),
                      //             GestureDetector(
                      //               onTap: () => homeController
                      //                   .dailyBreakdown.value = false,
                      //               child: Text(
                      //                 'Close breakdown'.tr,
                      //                 style: TextStyle(
                      //                   color: const Color(0xFF777777),
                      //                   fontSize: 10,
                      //                   fontFamily: 'Open',
                      //                   fontVariations: [
                      //                     FontVariation('wght', 400.0),
                      //                   ],
                      //                   decoration: TextDecoration.underline,
                      //                   decorationColor:
                      //                       const Color(0xFF777777),
                      //                 ),
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      // ),
                      // Gap(40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subscription Fee'.tr,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 600.0),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalPlatformCharges?.toStringAsFixed(2) ?? '0.00'}',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      Gap(12),
                      Divider(
                        color: Color.fromRGBO(238, 238, 238, 1),
                      ),
                      Gap(24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Payout'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontFamily: 'Open',
                              fontVariations: [
                                FontVariation('wght', 600.0),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(1) ?? '0.00'}',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 32,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      Gap(40),
                    ],
                  )
                : homeController.selectedTab.value == 'Weekly'
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                homeController.formatWeekRange(
                                        homeController.fromDate.value) ??
                                    '1-14 Apr',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  final pickedDate = await showCustomDatePicker(
                                      Get.context!,
                                      homeController.fromDate.value);
                                  if (pickedDate != null) {
                                    final weekRange =
                                        getCurrentWeekRange(date: pickedDate);
                                    log('toDATE IS $weekRange');

                                    homeController.fromDate.value =
                                        weekRange[0];
                                    homeController.toDate.value = weekRange[1];

                                    homeController.fromDate.refresh();
                                    homeController.toDate.refresh();

                                    await homeController.getDriverAnalytics(
                                        homeController.fromDate.value,
                                        homeController.toDate.value);
                                  }
                                },
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      calendar,
                                      color: Color.fromRGBO(71, 71, 71, 1),
                                    ),
                                    Gap(8),
                                    Text(
                                      'Select week'.tr,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: const Color(0xFF474747),
                                        fontSize: 12,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Gap(40),
                          // TODO: commented because we don't have values for now
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'Income'.tr,
                          //       textAlign: TextAlign.center,
                          //       style: TextStyle(
                          //         color: Colors.black,
                          //         fontSize: 16,
                          //         fontFamily: 'Open',
                          //         fontVariations: [
                          //           FontVariation('wght', 600.0),
                          //         ],
                          //       ),
                          //     ),
                          //     Row(
                          //       children: [
                          //         Text(
                          //           '8.2 €',
                          //           style: TextStyle(
                          //             color: Colors.black,
                          //             fontSize: 16,
                          //             fontFamily: 'Open',
                          //             fontVariations: [
                          //               FontVariation('wght', 600.0),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     )
                          //   ],
                          // ),
                          // Gap(12),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'In app payment'.tr,
                          //       style: TextStyle(
                          //         color: const Color(0xFF777777),
                          //         fontSize: 14,
                          //         fontFamily: 'Open',
                          //         fontVariations: [
                          //           FontVariation('wght', 400.0),
                          //         ],
                          //       ),
                          //     ),
                          //     Row(
                          //       children: [
                          //         Text(
                          //           '+8.2 €',
                          //           style: TextStyle(
                          //             color: const Color(0xFF777777),
                          //             fontSize: 16,
                          //             fontFamily: 'Open',
                          //             fontVariations: [
                          //               FontVariation('wght', 600.0),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                          // Gap(12),
                          // Obx(
                          //   () => homeController.weeklyBreakdown.value == false
                          //       ? GestureDetector(
                          //           onTap: () => homeController
                          //               .weeklyBreakdown.value = true,
                          //           child: Text(
                          //             'View breakdown'.tr,
                          //             style: TextStyle(
                          //               color: const Color(0xFF777777),
                          //               fontSize: 10,
                          //               fontFamily: 'Open',
                          //               fontVariations: [
                          //                 FontVariation('wght', 400.0),
                          //               ],
                          //               decoration: TextDecoration.underline,
                          //               decorationColor:
                          //                   const Color(0xFF777777),
                          //             ),
                          //           ),
                          //         )
                          //       : Column(
                          //           crossAxisAlignment:
                          //               CrossAxisAlignment.start,
                          //           children: [
                          //             Row(
                          //               mainAxisAlignment:
                          //                   MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   'Tips'.tr,
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 14,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 400.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   '+8.2 €',
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 16,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 600.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             Gap(12),
                          //             Row(
                          //               mainAxisAlignment:
                          //                   MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   'Toll Road'.tr,
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 14,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 400.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   '+8.2 €',
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 16,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 600.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             Gap(12),
                          //             Row(
                          //               mainAxisAlignment:
                          //                   MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   'Booking fee'.tr,
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 14,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 400.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   '+8.2 €',
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 16,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 600.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             Gap(12),
                          //             GestureDetector(
                          //               onTap: () => homeController
                          //                   .weeklyBreakdown.value = false,
                          //               child: Text(
                          //                 'Close breakdown',
                          //                 style: TextStyle(
                          //                   color: const Color(0xFF777777),
                          //                   fontSize: 10,
                          //                   fontFamily: 'Open',
                          //                   fontVariations: [
                          //                     FontVariation('wght', 400.0),
                          //                   ],
                          //                   decoration:
                          //                       TextDecoration.underline,
                          //                   decorationColor:
                          //                       const Color(0xFF777777),
                          //                 ),
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          // ),
                          // Gap(40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subscription Fee'.tr,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalPlatformCharges?.toStringAsFixed(2) ?? '0.00'}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Gap(12),
                          Divider(
                            color: Color.fromRGBO(238, 238, 238, 1),
                          ),
                          Gap(24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total Payout'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 24,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(1) ?? '0.00'}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 32,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Gap(40),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                homeController.formatToMonth(
                                        homeController.fromDate.value) ??
                                    'April',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () async {
                                  final pickedDate =
                                      await pickMonth(Get.context!);
                                  if (pickedDate != null) {
                                    final monthRange =
                                        getCurrentMonthRange(date: pickedDate);

                                    homeController.fromDate.value =
                                        monthRange[0];
                                    homeController.toDate.value = monthRange[1];

                                    homeController.fromDate.refresh();
                                    homeController.toDate.refresh();

                                    await homeController.getDriverAnalytics(
                                        homeController.fromDate.value,
                                        homeController.toDate.value);
                                  }
                                },
                                child: Row(
                                  children: [
                                    SvgPicture.asset(
                                      calendar,
                                      color: Color.fromRGBO(71, 71, 71, 1),
                                    ),
                                    Gap(8),
                                    Text(
                                      'Select month'.tr,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: const Color(0xFF474747),
                                        fontSize: 12,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 600.0),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Gap(40),
                          // TODO: commented because we don't have values for now
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'Income'.tr,
                          //       textAlign: TextAlign.center,
                          //       style: TextStyle(
                          //         color: Colors.black,
                          //         fontSize: 16,
                          //         fontFamily: 'Open',
                          //         fontVariations: [
                          //           FontVariation('wght', 600.0),
                          //         ],
                          //       ),
                          //     ),
                          //     Row(
                          //       children: [
                          //         Text(
                          //           '8.2 €',
                          //           style: TextStyle(
                          //             color: Colors.black,
                          //             fontSize: 16,
                          //             fontFamily: 'Open',
                          //             fontVariations: [
                          //               FontVariation('wght', 600.0),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     )
                          //   ],
                          // ),
                          // Gap(12),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [
                          //     Text(
                          //       'In app payment'.tr,
                          //       style: TextStyle(
                          //         color: const Color(0xFF777777),
                          //         fontSize: 14,
                          //         fontFamily: 'Open',
                          //         fontVariations: [
                          //           FontVariation('wght', 400.0),
                          //         ],
                          //       ),
                          //     ),
                          //     Row(
                          //       children: [
                          //         Text(
                          //           '+8.2 €',
                          //           style: TextStyle(
                          //             color: const Color(0xFF777777),
                          //             fontSize: 16,
                          //             fontFamily: 'Open',
                          //             fontVariations: [
                          //               FontVariation('wght', 600.0),
                          //             ],
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ],
                          // ),
                          // Gap(12),
                          // Obx(
                          //   () => homeController.monthlyBreakdown.value == false
                          //       ? GestureDetector(
                          //           onTap: () => homeController
                          //               .monthlyBreakdown.value = true,
                          //           child: Text(
                          //             'View breakdown'.tr,
                          //             style: TextStyle(
                          //               color: const Color(0xFF777777),
                          //               fontSize: 10,
                          //               fontFamily: 'Open',
                          //               fontVariations: [
                          //                 FontVariation('wght', 400.0),
                          //               ],
                          //               decoration: TextDecoration.underline,
                          //               decorationColor:
                          //                   const Color(0xFF777777),
                          //             ),
                          //           ),
                          //         )
                          //       : Column(
                          //           crossAxisAlignment:
                          //               CrossAxisAlignment.start,
                          //           children: [
                          //             Row(
                          //               mainAxisAlignment:
                          //                   MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   'Tips'.tr,
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 14,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 400.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   '+8.2 €',
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 16,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 600.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             Gap(12),
                          //             Row(
                          //               mainAxisAlignment:
                          //                   MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   'Toll Road'.tr,
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 14,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 400.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   '+8.2 €',
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 16,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 600.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             Gap(12),
                          //             Row(
                          //               mainAxisAlignment:
                          //                   MainAxisAlignment.spaceBetween,
                          //               children: [
                          //                 Text(
                          //                   'Booking fee'.tr,
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 14,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 400.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   '+8.2 €',
                          //                   style: TextStyle(
                          //                     color: const Color(0xFF777777),
                          //                     fontSize: 16,
                          //                     fontFamily: 'Open',
                          //                     fontVariations: [
                          //                       FontVariation('wght', 600.0),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //             Gap(12),
                          //             GestureDetector(
                          //               onTap: () => homeController
                          //                   .monthlyBreakdown.value = false,
                          //               child: Text(
                          //                 'Close breakdown',
                          //                 style: TextStyle(
                          //                   color: const Color(0xFF777777),
                          //                   fontSize: 10,
                          //                   fontFamily: 'Open',
                          //                   fontVariations: [
                          //                     FontVariation('wght', 400.0),
                          //                   ],
                          //                   decoration:
                          //                       TextDecoration.underline,
                          //                   decorationColor:
                          //                       const Color(0xFF777777),
                          //                 ),
                          //               ),
                          //             ),
                          //           ],
                          //         ),
                          // ),
                          // Gap(40),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Subscription Fee'.tr,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalPlatformCharges?.toStringAsFixed(2) ?? '0.00'}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Gap(12),
                          Divider(
                            color: Color.fromRGBO(238, 238, 238, 1),
                          ),
                          Gap(24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Total Payout'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 24,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Text(
                                    '€ ${homeController.newDriverAnalytics.value.data?.weeklySummary?.totalProfit?.toStringAsFixed(1) ?? '0.00'}',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 32,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Gap(40),
                        ],
                      ),
          ),
        ],
      ),
    );
  }
}

bool isAllZero(List<double> currentWeek, List<double> previousWeek) {
  if (currentWeek.length != 7 || previousWeek.length != 7) return false;

  return currentWeek.every((value) => value == 0) &&
      previousWeek.every((value) => value == 0);
}

class WeeklyChartNew extends StatelessWidget {
  final List<String> labels;
  final List<double> currentWeek;
  final List<double> previousWeek;
  const WeeklyChartNew({
    super.key,
    required this.labels,
    required this.currentWeek,
    required this.previousWeek,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
            lineTouchData: LineTouchData(
              touchTooltipData: LineTouchTooltipData(
                getTooltipColor: (touchedSpot) => Colors.white,
                getTooltipItems: (touchedSpots) {
                  return touchedSpots.map((LineBarSpot touchedSpot) {
                    return LineTooltipItem(
                      touchedSpot.y.toStringAsFixed(1),
                      TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }).toList();
                },
              ),
            ),
            borderData: FlBorderData(show: false),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    int index = value.toInt();
                    if (index < 0 || index >= labels.length) {
                      return const SizedBox();
                    }
                    return Text(
                      labels[index],
                      style: TextStyle(
                        color: const Color(0xFF515156),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    );
                  },
                  interval: 1,
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: true, reservedSize: 40),
              ),
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles:
                  AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(show: false),
            lineBarsData: [
              // Current week (blue + gradient fill)
              LineChartBarData(
                spots: List.generate(
                  currentWeek.length,
                  (i) => FlSpot(i.toDouble(), currentWeek[i]),
                ),
                isCurved: true,
                color: const Color.fromRGBO(0, 106, 255, 0.8),
                barWidth: 2,
                dotData: FlDotData(show: false),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    colors: [
                      const Color.fromRGBO(0, 106, 255, 1),
                      const Color.fromRGBO(217, 217, 217, 0),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
              // Previous week (dashed grey line)
              LineChartBarData(
                spots: List.generate(
                  previousWeek.length,
                  (i) => FlSpot(i.toDouble(), previousWeek[i]),
                ),
                isCurved: true,
                color: Colors.grey,
                dashArray: [6, 4],
                barWidth: 2,
                dotData: FlDotData(show: false),
                belowBarData: BarAreaData(show: false),
              ),
            ],
            minX: 0,
            maxX: labels.length.toDouble() - 1,
            minY: 0,
            maxY: isAllZero(currentWeek, previousWeek) ? 100 : null),
      ),
    );
  }
}
