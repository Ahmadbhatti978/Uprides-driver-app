import 'package:bold_driver/features/help/view/help_customer_view.dart';
import 'package:bold_driver/features/help/view/ride_cancellation_view.dart';
import 'package:bold_driver/features/profile/view/report_issue_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class HelpView extends StatelessWidget {
  const HelpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ScreensAppbar(title: 'Help'.tr),
      body: SingleChildScrollView(
        child: Container(
          padding:
              const EdgeInsets.only(left: 16, right: 16, bottom: 16, top: 32),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Get Help'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'Red Hat Display',
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 600.0),
                  ],
                ),
              ),
              Gap(8),
              Text(
                'Let us know your concern. Select the below listed category for which you need help.'
                    .tr,
                style: TextStyle(
                  color: Color(0xFF777777),
                  fontSize: 14,
                  fontFamily: 'Open',
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
              Gap(32),
              Divider(
                color: Color(0xffDDDDDD),
              ),
              Gap(25),
              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => Get.to(() => const HelpCustomerView()),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Help with a customer'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Color.fromRGBO(119, 119, 119, 1),
                    ),
                  ],
                ),
              ),
              Gap(25),
              Divider(
                color: Color(0xffDDDDDD),
              ),
              Gap(25),
              // TODO: commented this out for now
              // InkWell(
              //   splashColor: Colors.transparent,
              //   highlightColor: Colors.transparent,
              //   onTap: () => Get.to(() => const ReportIssueView()),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       Text(
              //         'Report app issue'.tr,
              //         style: TextStyle(
              //           color: Colors.black,
              //           fontSize: 16,
              //           fontFamily: 'Red Hat Display',
              //           fontVariations: [
              //             FontVariation('wght', 500.0),
              //           ],
              //         ),
              //       ),
              //       Icon(
              //         Icons.arrow_forward_ios,
              //         size: 16,
              //         color: Color.fromRGBO(119, 119, 119, 1),
              //       ),
              //     ],
              //   ),
              // ),
              // Gap(25),
              // Divider(
              //   color: Color(0xffDDDDDD),
              // ),
              // Gap(25),
              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => Get.to(() => const RideCancellationView()),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ride cancellation'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
                      color: Color.fromRGBO(119, 119, 119, 1),
                    ),
                  ],
                ),
              ),
              Gap(25),
              Divider(
                color: Color(0xffDDDDDD),
              ),
              Gap(25),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       'Other help',
              //       style: TextStyle(
              //         color: Colors.black,
              //         fontSize: 16,
              //         fontFamily: 'Red Hat Display',
              //         fontVariations: [
              //           FontVariation('wght', 500.0),
              //         ],
              //       ),
              //     ),
              //     Icon(
              //       Icons.arrow_forward_ios,
              //       size: 16,
              //       color: Color.fromRGBO(119, 119, 119, 1),
              //     ),
              //   ],
              // ),
              // Gap(25),
              // Divider(
              //   color: Color(0xffDDDDDD),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
