import 'dart:developer';

import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/features/Intracity/view/dropoff_location.dart';
import 'package:bold_driver/features/Intracity/view/intercitycharges_view.dart';
import 'package:bold_driver/features/Intracity/view/pickup_location.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CreateIntercityRide extends StatelessWidget {
  const CreateIntercityRide({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntracityController());
    final homeController = Get.put(HomeController());
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark));
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                  top: 6.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  const TextSpan(
                                    text: 'Hello,',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 26,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                  const TextSpan(
                                    text: ' ',
                                    style: TextStyle(
                                      color: Color(0xFF18C4B8),
                                      fontSize: 26,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                  TextSpan(
                                    text: homeController
                                            .authenticationController
                                            .driverModel
                                            .value
                                            .fullName!
                                            .isEmpty
                                        ? 'Mukesh'
                                        : homeController
                                            .authenticationController
                                            .driverModel
                                            .value
                                            .fullName,
                                    style: const TextStyle(
                                      color: Color(0xFF18C4B8),
                                      fontSize: 26,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          CircleAvatar(
                            child: Image.asset(demoImage),
                          ),
                        ],
                      ),
                    ),
                    const Gap(20),
                    const Text(
                      'Create your intercity ride',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(4),
                    const Text(
                      'Please enter the details and continue',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    const Gap(32),
                    Obx(
                      () => Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              controller.selectDateForInterCity();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 18.0,
                              ),
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5F5F5),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    controller.dateForIntercity.value.isEmpty
                                        ? 'DD/MM/YYYY'
                                        : controller.dateForIntercity.value,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 400.0),
                                      ],
                                    ),
                                  ),
                                  const Spacer(),
                                  SvgPicture.asset(calendar),
                                ],
                              ),
                            ),
                          ),
                          const Gap(8),
                          GestureDetector(
                            onTap: () {
                              controller.selectTimeForInterCity();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                                vertical: 18.0,
                              ),
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5F5F5),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller
                                                .timeForIntercity.value.isEmpty
                                            ? '00 : 00 AM'
                                            : controller.timeForIntercity.value,
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 400.0),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  SvgPicture.asset(time),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(32),
                    const Text(
                      'What’s your pickup location?',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(8),
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          log('pressed');
                          Get.to(const PickupLocationScreen());
                        },
                        child: Container(
                          color: const Color.fromRGBO(245, 245, 245, 1),
                          child: TextField(
                            readOnly: true,
                            enabled: false,
                            decoration: InputDecoration(
                              hintText:
                                  controller.currentPickupAddress.value.isEmpty
                                      ? 'Enter your location'
                                      : controller.currentPickupAddress.value,
                              hintStyle: const TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 15,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                              prefixIcon: Image.asset(locationcircle),
                              suffixIcon: Image.asset(pinlocation),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(8),
                    const Text(
                      'What’s your drop off location?',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(8),
                    Obx(
                      () => GestureDetector(
                        onTap: () {
                          Get.to(() => const DropoffLocation());
                        },
                        child: Container(
                          color: const Color.fromRGBO(245, 245, 245, 1),
                          child: TextField(
                            readOnly: false,
                            enabled: false,
                            decoration: InputDecoration(
                              hintText:
                                  controller.currentDropoffAddress.value.isEmpty
                                      ? 'Enter your location'
                                      : controller.currentDropoffAddress.value,
                              hintStyle: const TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 15,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 400.0),
                                ],
                              ),
                              prefixIcon: Image.asset(dropoffintercitypng),
                              suffixIcon: Image.asset(pinlocation),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Gap(6),
                  ],
                ),
              ),
              const Divider(),
              const Gap(16),
              Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'How many seats you have in your vehicle?',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                    const Gap(8),
                    Obx(
                      () => Row(
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                RichText(
                                  text: TextSpan(
                                    text: homeController
                                                    .vehicleInfo.value.data ==
                                                null ||
                                            homeController.vehicleInfo.value
                                                    .data!.assignmentDetails ==
                                                null
                                        ? 'Jaguar XJ : '
                                        : '${homeController.vehicleInfo.value.data?.assignmentDetails?.vehicleId?.brandName} ${homeController.vehicleInfo.value.data?.assignmentDetails?.vehicleId?.model} : ',
                                    style: const TextStyle(
                                      color: Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: homeController.vehicleInfo.value
                                                        .data ==
                                                    null ||
                                                homeController
                                                        .vehicleInfo
                                                        .value
                                                        .data!
                                                        .assignmentDetails ==
                                                    null
                                            ? 'DL01 AM 120'
                                            : homeController
                                                .vehicleInfo
                                                .value
                                                .data
                                                ?.assignmentDetails
                                                ?.vehicleId
                                                ?.registrationNumber,
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 16,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 600.0),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Text(
                                  'Enter the total seat your vehicle have',
                                  style: TextStyle(
                                    color: Color(0xFF777777),
                                    fontSize: 14,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 400),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          const Gap(8),
                          const Image(
                            image: AssetImage(vehicleimage),
                          )
                        ],
                      ),
                    ),
                    // const Text(
                    //   'Different vehicle?',
                    //   style: TextStyle(
                    //     decoration: TextDecoration.underline,
                    //     decorationColor: Color(0xFF18C4B8),
                    //     color: Color(0xFF18C4B8),
                    //     fontSize: 11,
                    //     fontFamily: 'Open',
                    //     fontVariations: [
                    //       FontVariation('wght', 600.0),
                    //     ],
                    //   ),
                    // ),
                  ],
                ),
              ),
              const Gap(8),
              // const Divider(),
              // const Gap(16),
              Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  right: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const Text(
                    //   'How many seats you have?',
                    //   style: TextStyle(
                    //     color: Colors.black,
                    //     fontSize: 20,
                    //     fontFamily: 'Red Hat Display',
                    //     fontVariations: [
                    //       FontVariation('wght', 600.0),
                    //     ],
                    //   ),
                    // ),
                    // const Gap(2),
                    // const Text(
                    //   'Enter the total seat your vehicle have',
                    //   style: TextStyle(
                    //     color: Color(0xFF777777),
                    //     fontSize: 14,
                    //     fontFamily: 'Open',
                    //     fontVariations: [
                    //       FontVariation('wght', 400.0),
                    //     ],
                    //   ),
                    // ),
                    // const Gap(16),
                    Obx(
                      () => Container(
                        padding: const EdgeInsets.all(4),
                        decoration: ShapeDecoration(
                          color: const Color(0xFFF3F3F3),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (controller.seats.value == 1) {
                                } else {
                                  controller.seats.value--;
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 8),
                                clipBehavior: Clip.antiAlias,
                                decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8)),
                                ),
                                child: SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: SvgPicture.asset(minus),
                                ),
                              ),
                            ),
                            Text(
                              '${controller.seats.value}',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontFamily: 'Red Hat Display',
                                fontWeight: FontWeight.w600,
                                height: 0,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                if (controller.seats.value <
                                    (controller
                                            .homeController
                                            .vehicleInfo
                                            .value
                                            .data
                                            ?.assignmentDetails
                                            ?.vehicleId
                                            ?.seats
                                            ?.toInt() ??
                                        0)) {
                                  controller.seats.value++;
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 8),
                                clipBehavior: Clip.antiAlias,
                                decoration: ShapeDecoration(
                                  color: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Icon(Icons.add),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(48),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 50),
                  ),
                  onPressed: () {
                    if (controller.dateForIntercity.value.isEmpty) {
                      showGetxSnackBar('Error', 'Select date');
                    } else if (controller.timeForIntercity.value.isEmpty) {
                      showGetxSnackBar('Error', 'Select time');
                    } else if (controller.currentPickupPosition.value ==
                        controller.currentDropoffPosition.value) {
                      showGetxSnackBar('Error',
                          'pickup and dropoff location can\'t be same');
                    } else if (controller.seats.value == 0) {
                      showGetxSnackBar(
                          'Erro', 'Seats should be greater than 0');
                    } else {
                      Get.to(() => const IntercityChargesView());
                    }
                  },
                  child: const Text('Continue'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
