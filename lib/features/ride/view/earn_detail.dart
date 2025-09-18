import 'package:bold_driver/features/ride/controller/ride_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intercom_flutter/intercom_flutter.dart';

class EarnDetail extends StatelessWidget {
  const EarnDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RideController>();

    return Scaffold(
      appBar: ScreensAppbar(
        title: controller.specificRideHistoryModel.value.data?.createdAt != null
            ? controller.formatAppBarDateTime(
                controller.specificRideHistoryModel.value.data?.createdAt ??
                    DateTime.now())
            : '24 Jun, 2024, 6:17',
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 10),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    clipBehavior: Clip.antiAlias,
                    decoration: const BoxDecoration(),
                    child: SvgPicture.asset(pickup),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            'Pick up'.tr,
                            style: TextStyle(
                              color: Color(0xFF999999),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: <FontVariation>[
                                FontVariation('wght', 600.0)
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            controller.specificRideHistoryModel.value.data
                                    ?.rideRequest?.pickupAddress ??
                                '64, HI Street Road, New Delhi',
                            style: const TextStyle(
                              color: Color(0xFF111111),
                              fontSize: 14,
                              fontFamily: 'Red Hat Display',
                              fontVariations: <FontVariation>[
                                FontVariation('wght', 500.0)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              // const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Row(
                  children: [
                    SvgPicture.asset(line),
                  ],
                ),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 20,
                    height: 20,
                    clipBehavior: Clip.antiAlias,
                    decoration: const BoxDecoration(),
                    child: SvgPicture.asset(dropoff),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: double.infinity,
                          child: Text(
                            'Drop off'.tr,
                            style: TextStyle(
                              color: Color(0xFF999999),
                              fontSize: 14,
                              fontFamily: 'Open',
                              fontVariations: <FontVariation>[
                                FontVariation('wght', 600.0)
                              ],
                            ),
                          ),
                        ),
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            child: Text(
                              controller.specificRideHistoryModel.value.data
                                      ?.rideRequest?.dropoffAddress ??
                                  '64, HI Street Road, New Delhi',
                              style: const TextStyle(
                                color: Color(0xFF111111),
                                fontSize: 14,
                                fontFamily: 'Red Hat Display',
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 500.0)
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Uprides ${controller.specificRideHistoryModel.value.data?.rideTypeId?.name ?? 'Regular'}',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 600.0),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      try {
                        final userEmail = controller.authenticationController
                            .newDriverModel.value.email;
                        // Check if user is logged in and has email
                        if (userEmail != null && userEmail.isNotEmpty) {
                          // Register identified user with email
                          await Intercom.instance.loginIdentifiedUser(
                            email: userEmail,
                          );
                        } else {
                          // Register unidentified user if no email available
                          await Intercom.instance.loginUnidentifiedUser();
                        }

                        // Display the messenger
                        await Intercom.instance.displayMessenger();
                      } catch (e) {
                        print('Error with Intercom: $e');
                        // Fallback to unidentified user if there's an error
                        try {
                          await Intercom.instance.loginUnidentifiedUser();
                          await Intercom.instance.displayMessenger();
                        } catch (fallbackError) {
                          print('Fallback Intercom error: $fallbackError');
                        }
                      }
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(supportIcon),
                        Gap(8),
                        Text(
                          'Need help?'.tr,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400),
                            ],
                            decoration: TextDecoration.underline,
                            decorationColor: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Gap(24),
              // Image.asset(map1),
              Container(
                height: 140,
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      width: 1,
                      color: const Color(0xFFDDDDDD),
                    ),
                  ),
                ),
                child: Obx(
                  () => GoogleMap(
                    onMapCreated:
                        controller.onMapCreated, // Initialize map controller
                    initialCameraPosition: CameraPosition(
                      target: controller.currentPosition.value,
                      zoom: 16.0,
                    ),
                    markers: controller.markers,
                    polylines: controller.polylines,
                    compassEnabled: false,
                    zoomControlsEnabled: false,
                    zoomGesturesEnabled: false,
                  ),
                ),
                // Show loading until map is ready
              ),
              const Gap(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Duration'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                      Gap(8),
                      Text(
                        '${((controller.specificRideHistoryModel.value.data?.rideRequest?.totalEta ?? 0) / 60).round().toStringAsFixed(1)} min',
                        style: TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Distance'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                      Gap(8),
                      Text(
                        '${((controller.specificRideHistoryModel.value.data?.rideRequest?.distanceInMeters ?? 0) / 1000).toStringAsFixed(1)} km',
                        style: TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Gap(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(diamondSymbol),
                  Gap(8),
                  Text(
                    '0 points earned'.tr,
                    style: TextStyle(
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
              Divider(
                color: Color(0xffEEEEEE),
              ),
              Gap(24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Base fare'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 500.0),
                      ],
                    ),
                  ),
                  Text(
                    '€ ${controller.specificRideHistoryModel.value.data?.farePrice?.toStringAsFixed(2) ?? '0.00'}',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 500.0),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'VAT'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 500.0),
                      ],
                    ),
                  ),
                  Text(
                    '€ ${controller.specificRideHistoryModel.value.data?.vat?.toStringAsFixed(2) ?? '0.00'}',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 500.0),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Payment Gateway Fee'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 500.0),
                      ],
                    ),
                  ),
                  Text(
                    '€ ${controller.specificRideHistoryModel.value.data?.platformCharges?.toStringAsFixed(2) ?? '0.00'}',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 500.0),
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
                    'My Earning'.tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 700.0),
                      ],
                    ),
                  ),
                  if (controller.specificRideHistoryModel.value.data
                          ?.isDriverCancelled ==
                      true)
                    Text(
                      '€ 0.00',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    )
                  else
                    Text(
                      '€ ${(controller.specificRideHistoryModel.value.data?.payToDriver ?? 0.0).toStringAsFixed(2)}',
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
              Container(
                padding: EdgeInsets.symmetric(horizontal: 38, vertical: 8),
                decoration: ShapeDecoration(
                  color: const Color(0x1E18C4B8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 16,
                      color: Colors.black,
                    ),
                    Gap(8),
                    Flexible(
                      child: Text(
                        'Uprides collects only subscription'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
