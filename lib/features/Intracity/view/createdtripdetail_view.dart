import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:bold_driver/features/Intracity/view/success_view.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../util/image_assets.dart';

class CreatedTripDetailView extends StatelessWidget {
  const CreatedTripDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(IntracityController());
    final homeController = Get.put(HomeController());
    return Scaffold(
      appBar: const ScreensAppbar(title: 'Trip Details'),
      body: Padding(
        padding: const EdgeInsets.only(
          bottom: 15.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(10),
                    Obx(
                      () => SizedBox(
                        height: Get.height * 0.30,
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: controller.currentPickupPosition.value,
                            zoom: 13.0,
                          ),
                          markers: controller.markers,
                          polylines: controller.polylines,
                          onMapCreated: controller.onMapCreated,
                        ),
                      ),
                    ),
                    const Gap(30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  // Pick-up icon and name
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        children: [
                                          SvgPicture.asset(pickup),
                                          Container(
                                            height:
                                                28, // Adjust this height to extend the line between the points
                                            width: 2,
                                            color: Colors.black,
                                          ),
                                          SvgPicture.asset(dropoffintercity)
                                        ],
                                      ),
                                      const Gap(8),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Obx(
                                            () => Text(
                                              controller.currentPickupAddress
                                                      .value.isEmpty
                                                  ? 'Pick-up city name'
                                                  : controller
                                                      .currentPickupAddress
                                                      .value,
                                              style: const TextStyle(
                                                color: Colors.black,
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                fontVariations: [
                                                  FontVariation('wght', 400.0),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const Gap(28),
                                          Obx(
                                            () => Text(
                                              controller.currentDropoffAddress
                                                      .value.isEmpty
                                                  ? 'Drop-off city name'
                                                  : controller
                                                      .currentDropoffAddress
                                                      .value,
                                              style: const TextStyle(
                                                color: Colors.black,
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
                                    ],
                                  ),
                                ],
                              ),
                              const Image(
                                image: AssetImage(vehicleimage),
                              ),
                            ],
                          ),
                          const Gap(16),
                          Row(
                            children: [
                              const Text(
                                'Total available seats :',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              const Gap(12),
                              Obx(
                                () => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 1),
                                  clipBehavior: Clip.antiAlias,
                                  decoration: ShapeDecoration(
                                    color: const Color(0xFFF3F3F3),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(2)),
                                  ),
                                  child: Text(
                                    controller.seats.value.toString(),
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(16),
                          Row(
                            children: [
                              const Text(
                                'Per passenger charge',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              const Gap(12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 1),
                                clipBehavior: Clip.antiAlias,
                                decoration: ShapeDecoration(
                                  color: const Color(0xFFF3F3F3),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(2)),
                                ),
                                child: Text(
                                  controller.amountController.text.isEmpty
                                      ? '\$0'
                                      : '\$${controller.amountController.text}',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontFamily: 'Red Hat Display',
                                    fontVariations: [
                                      FontVariation('wght', 700.0),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const Gap(16),
                          Row(
                            children: [
                              Text(
                                controller.dateForIntercity.value.isEmpty &&
                                        controller
                                            .timeForIntercity.value.isEmpty
                                    ? '02/10/2024, 2pm'
                                    : '${controller.dateForIntercity.value}, ${controller.timeForIntercity.value}',
                                style: const TextStyle(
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
                          const Gap(24),
                        ],
                      ),
                    ),
                    const Divider(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        fixedSize: Size(Get.width / 2, 50),
                        backgroundColor: Colors.white,
                        side: const BorderSide(
                          color: Color.fromRGBO(24, 196, 184, 1),
                        ),
                      ),
                      onPressed: () {
                        Get.until(
                          (route) => Get.currentRoute == '/CreateIntercityRide',
                        );
                      },
                      child: const Text(
                        'Edit ride',
                        style: TextStyle(
                          color: Color.fromRGBO(24, 196, 184, 1),
                        ),
                      ),
                    ),
                  ),
                  const Gap(10),
                  Obx(
                    () => Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          fixedSize: Size(Get.width / 2, 50),
                        ),
                        onPressed: () {
                          if (controller.isRequestButton.value) {
                          } else {
                            controller.createIntraCityRide().then(
                              (value) {
                                if (value) {
                                  controller.startTimer();
                                  Get.to(() => const SuccessView());
                                }
                              },
                            );
                          }
                        },
                        child: controller.isRequestButton.value
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Create ride'),
                      ),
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
