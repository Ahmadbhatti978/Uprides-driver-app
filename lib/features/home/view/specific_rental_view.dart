import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

class SpecificRentalView extends StatelessWidget {
  const SpecificRentalView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    debugPrint('vehicle images ===== ${controller.vehicleImages.length}');
    String _getInitials(String? fullName) {
      if (fullName == null || fullName.trim().isEmpty) return "?";

      final parts = fullName
          .trim()
          .split(" ")
          .where((e) => e.trim().isNotEmpty) // filter empty tokens
          .toList();

      if (parts.isEmpty) return "?";

      // First letter (safe check)
      final first = parts[0].isNotEmpty ? parts[0][0].toUpperCase() : "";

      if (parts.length == 1) {
        return first.isNotEmpty ? first : "?";
      }

      // Second letter (safe check from second part, not last)
      final second = parts[1].isNotEmpty ? parts[1][0].toUpperCase() : "";

      // Return both if available, else fallback to single or "?"
      return (first + second).isNotEmpty
          ? (first + second)
          : (first.isNotEmpty ? first : "?");
    }

    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: 'Listings'.tr,
          gobackLoader: controller.requestRentalLoader.value ||
              controller.chatRentalLoader.value,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: 16.0,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 38.0),
                            child: CarouselSlider(
                              items: controller.vehicleImages
                                  .map((e) => CachedNetworkImage(
                                        imageUrl: e,
                                      ))
                                  .toList(),
                              options: CarouselOptions(
                                enlargeCenterPage: true,
                                height: 175,
                                autoPlay: true,
                              ),
                            ),
                          ),
                          const Gap(13),
                          Text(
                            controller.newSpecificListingVehicleDetail.value
                                            .vehicleListing !=
                                        null &&
                                    controller
                                            .newSpecificListingVehicleDetail
                                            .value
                                            .vehicleListing!
                                            .vehicleId!
                                            .brandName !=
                                        null &&
                                    controller
                                            .newSpecificListingVehicleDetail
                                            .value
                                            .vehicleListing!
                                            .vehicleId!
                                            .vehicleModel !=
                                        null
                                ? '${controller.newSpecificListingVehicleDetail.value.vehicleListing!.vehicleId!.brandName} ${controller.newSpecificListingVehicleDetail.value.vehicleListing!.vehicleId!.vehicleModel}'
                                : 'Demo Name',
                            style: const TextStyle(
                              fontFamily: 'Red Hat Display',
                              fontSize: 20,
                              fontVariations: [
                                FontVariation('wght', 700.0),
                              ],
                              color: Color.fromRGBO(0, 0, 0, 1),
                            ),
                          ),
                          const Gap(12),
                          Text(
                            controller.newSpecificListingVehicleDetail.value
                                            .vehicleListing !=
                                        null &&
                                    controller
                                            .newSpecificListingVehicleDetail
                                            .value
                                            .vehicleListing!
                                            .vehicleId!
                                            .registrationNumber !=
                                        null
                                ? '${controller.newSpecificListingVehicleDetail.value.vehicleListing!.vehicleId!.registrationNumber}'
                                : 'No Plate',
                            style: const TextStyle(
                              fontFamily: 'Open',
                              fontSize: 14,
                              fontVariations: [
                                FontVariation('wght', 600.0),
                              ],
                              color: Color.fromRGBO(119, 119, 119, 1),
                            ),
                          ),
                          const Gap(32),
                        ],
                      ),
                      const Divider(
                        height: 1,
                        color: Color.fromRGBO(238, 238, 238, 1),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          top: 29.0,
                          left: 16.0,
                          right: 16.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Vehicle Details'.tr,
                              style: TextStyle(
                                fontFamily: 'Red Hat Display',
                                fontSize: 20,
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                                color: Color.fromRGBO(0, 0, 0, 1),
                              ),
                            ),
                            const Gap(16),
                            Container(
                              padding: const EdgeInsets.only(
                                left: 16.0,
                                top: 8.0,
                                bottom: 8.0,
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  width: 1,
                                  color: const Color.fromRGBO(238, 238, 238, 1),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                    child: controller
                                                .newSpecificListingVehicleDetail
                                                .value
                                                .vehicleListing
                                                ?.vehicleImages
                                                ?.front !=
                                            null
                                        ? CachedNetworkImage(
                                            imageUrl: controller
                                                .newSpecificListingVehicleDetail
                                                .value
                                                .vehicleListing!
                                                .vehicleImages!
                                                .front!,
                                            fit: BoxFit.cover,
                                          )
                                        : SvgPicture.asset(logo),
                                  ),
                                  const Gap(8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          controller.newSpecificListingVehicleDetail.value
                                                          .vehicleListing !=
                                                      null &&
                                                  controller
                                                          .newSpecificListingVehicleDetail
                                                          .value
                                                          .vehicleListing!
                                                          .vehicleId!
                                                          .brandName !=
                                                      null &&
                                                  controller
                                                          .newSpecificListingVehicleDetail
                                                          .value
                                                          .vehicleListing!
                                                          .vehicleId!
                                                          .vehicleModel !=
                                                      null
                                              ? '${controller.newSpecificListingVehicleDetail.value.vehicleListing!.vehicleId!.brandName} ${controller.newSpecificListingVehicleDetail.value.vehicleListing!.vehicleId!.vehicleModel}'
                                              : 'Demo Name',
                                          style: const TextStyle(
                                            fontFamily: 'Open',
                                            fontSize: 14,
                                            fontVariations: [
                                              FontVariation('wght', 700.0),
                                            ],
                                            color: Color.fromRGBO(0, 0, 0, 1),
                                          ),
                                        ),
                                        const Gap(2),
                                        Text(
                                          controller
                                                      .newSpecificListingVehicleDetail
                                                      .value
                                                      .vehicleListing!
                                                      .vehicleId!
                                                      .createdAt !=
                                                  null
                                              ? 'registered_on'.trParams({
                                                  'date': DateFormat('MMMM d')
                                                      .format(controller
                                                          .newSpecificListingVehicleDetail
                                                          .value
                                                          .vehicleListing!
                                                          .createdAt!),
                                                })
                                              : 'Not Registered',
                                          style: const TextStyle(
                                            fontFamily: 'Open',
                                            fontSize: 14,
                                            fontVariations: [
                                              FontVariation('wght', 400.0),
                                            ],
                                            color: Color.fromRGBO(
                                                119, 119, 119, 1),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Gap(32),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16.0),
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(250, 250, 250, 1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Fuel type'.tr,
                                    style: TextStyle(
                                      fontFamily: 'Red Hat Display',
                                      fontSize: 20,
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                  const Gap(16),
                                  Row(
                                    children: [
                                      SvgPicture.asset(fuelPump),
                                      const Gap(8),
                                      Text(
                                        controller
                                                .newSpecificListingVehicleDetail
                                                .value
                                                .vehicleListing
                                                ?.vehicleId
                                                ?.vehicleType ??
                                            'Diesel',
                                        style: const TextStyle(
                                          color: Colors.black,
                                          fontSize: 14,
                                          fontFamily: 'Open',
                                          fontVariations: [
                                            FontVariation('wght', 700.0),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const Gap(32),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: ShapeDecoration(
                                color: const Color.fromRGBO(250, 250, 250, 1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Charges'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 17,
                                    ),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text.rich(
                                              TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text:
                                                        '€ ${controller.newSpecificListingVehicleDetail.value.vehicleListing!.rentalAmountWeekly ?? '200'} ',
                                                    style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 16,
                                                      fontFamily:
                                                          'Red Hat Display',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 700.0),
                                                      ],
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: 'per week'.tr,
                                                    style: TextStyle(
                                                      color: Color(0xFF999999),
                                                      fontSize: 16,
                                                      fontFamily:
                                                          'Red Hat Display',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 600.0),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        // const Gap(4),
                                        // const Text(
                                        //   'Turpis nunc auctor vel amet convallis non viverra.',
                                        //   style: TextStyle(
                                        //     color: Color(0xFF999999),
                                        //     fontSize: 14,
                                        //     fontFamily: 'Red Hat Display',
                                        //     fontVariations: [
                                        //       FontVariation('wght', 600.0),
                                        //     ],
                                        //   ),
                                        // ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 17,
                                    ),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Refundable deposit'.tr,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 600.0),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Gap(4),
                                        Text(
                                          '€ ${controller.newSpecificListingVehicleDetail.value.vehicleListing!.refundableDeposit ?? '0'}',
                                          style: const TextStyle(
                                            color: Color(0xFF999999),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
                                            fontVariations: [
                                              FontVariation('wght', 600.0),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 17,
                                    ),
                                    decoration: ShapeDecoration(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              'Other Driver Cost'.tr,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 16,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 600.0),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Gap(4),
                                        Text(
                                          '€ ${controller.newSpecificListingVehicleDetail.value.vehicleListing!.otherDriverCosts ?? '0'}',
                                          style: const TextStyle(
                                            color: Color(0xFF999999),
                                            fontSize: 14,
                                            fontFamily: 'Red Hat Display',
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
                            ),
                            const Gap(32),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFAFAFA),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Benefits'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                  const Gap(16),
                                  controller
                                          .newSpecificListingVehicleDetail
                                          .value
                                          .vehicleListing!
                                          .benefits!
                                          .isNotEmpty
                                      ? ListView.separated(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          separatorBuilder: (context, index) =>
                                              SizedBox(
                                            height: 8.0,
                                          ),
                                          itemCount: controller
                                              .newSpecificListingVehicleDetail
                                              .value
                                              .vehicleListing!
                                              .benefits!
                                              .length,
                                          itemBuilder: (context, index) {
                                            final benefit = controller
                                                .newSpecificListingVehicleDetail
                                                .value
                                                .vehicleListing!
                                                .benefits![index];
                                            return Text(
                                              ' •  ${benefit.benefit}',
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 600.0),
                                                ],
                                              ),
                                            );
                                          },
                                        )
                                      : SizedBox.shrink(),
                                  controller
                                          .newSpecificListingVehicleDetail
                                          .value
                                          .vehicleListing!
                                          .benefits!
                                          .isNotEmpty
                                      ? const Gap(16)
                                      : SizedBox.shrink(),
                                  Text(
                                    'List of other benefits'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    controller
                                            .newSpecificListingVehicleDetail
                                            .value
                                            .vehicleListing!
                                            .otherBenefits ??
                                        'Lorem ipsum dolor sit amet consectetur. Turpis nunc auctor vel amet convallis non viverra. Vel aliquam cras scelerisque rhoncus nunc sed vitae aliquet morbi.',
                                    style: const TextStyle(
                                      color: Color(0xFF999999),
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                            const Gap(32),
                            Text(
                              'Address'.tr,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontFamily: 'Red Hat Display',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                            const Gap(16),
                            Container(
                              height: 150,
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedRectangleBorder(
                                  side: const BorderSide(
                                      width: 1, color: Color(0xFFDDDDDD)),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: GoogleMap(
                                fortyFiveDegreeImageryEnabled: true,
                                zoomControlsEnabled: false,
                                onMapCreated: controller.onVehicleMapCreated,
                                initialCameraPosition: CameraPosition(
                                  target:
                                      controller.vehiclePickupLocation.value,
                                  zoom: 16.0,
                                ),
                                markers: controller.vehiclePickupMarker,
                                myLocationEnabled: false,
                                myLocationButtonEnabled: false,
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.only(
                                  top: 16, left: 16, bottom: 16),
                              clipBehavior: Clip.antiAlias,
                              decoration: const ShapeDecoration(
                                color: Color(0xFFF3F3F3),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(8),
                                    bottomRight: Radius.circular(8),
                                  ),
                                ),
                              ),
                              child: Text(
                                // 'Full address: ${controller.newSpecificListingVehicleDetail.value.organizationDetails?.address?.completeAddress ?? 'Full address: Mall road, Tennis stadium, Airport, Portugal'}, ${controller.newSpecificListingVehicleDetail.value.organizationDetails?.address?.area ?? 'Full address: Mall road, Tennis stadium, Airport, Portugal'}',
                                'full_address'.trParams({
                                  'address': controller
                                          .newSpecificListingVehicleDetail
                                          .value
                                          .organizationDetails
                                          ?.address
                                          ?.completeAddress ??
                                      '64, HI Street Road, New Delhi',
                                  'area': controller
                                          .newSpecificListingVehicleDetail
                                          .value
                                          .organizationDetails
                                          ?.address
                                          ?.area ??
                                      '64, HI Street Road, New Delhi',
                                }),
                                style: const TextStyle(
                                  color: Color(0xFF777777),
                                  fontSize: 16,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                            ),
                            const Gap(32),
                            Text(
                              'Your Requirements'.tr,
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
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.only(
                                top: 18,
                                left: 16,
                                right: 8,
                                bottom: 21,
                              ),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFAFAFA),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  controller
                                          .newSpecificListingVehicleDetail
                                          .value
                                          .vehicleListing!
                                          .driverRequirements!
                                          .isNotEmpty
                                      ? ListView.separated(
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          separatorBuilder: (context, index) =>
                                              SizedBox(
                                            height: 8.0,
                                          ),
                                          itemCount: (controller
                                                      .newSpecificListingVehicleDetail
                                                      .value
                                                      .vehicleListing!
                                                      .driverRequirements!
                                                      .length /
                                                  2)
                                              .ceil(),
                                          itemBuilder: (context, index) {
                                            final driverRequirements = controller
                                                .newSpecificListingVehicleDetail
                                                .value
                                                .vehicleListing!
                                                .driverRequirements!;

                                            final driver =
                                                driverRequirements[index * 2];
                                            final bool hasSecondItem =
                                                (index * 2 + 1) <
                                                    driverRequirements.length;
                                            final driverNext = hasSecondItem
                                                ? driverRequirements[
                                                    index * 2 + 1]
                                                : null;

                                            return Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    ' •  ${driver.requirement}',
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 12,
                                                      fontFamily:
                                                          'Red Hat Display',
                                                      fontVariations: [
                                                        FontVariation(
                                                            'wght', 400.0)
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: driverNext != null
                                                      ? Text(
                                                          ' •  ${driverNext.requirement}',
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 12,
                                                            fontFamily:
                                                                'Red Hat Display',
                                                            fontVariations: [
                                                              FontVariation(
                                                                  'wght', 400.0)
                                                            ],
                                                          ),
                                                        )
                                                      : SizedBox(), // Empty space if no second item
                                                ),
                                              ],
                                            );
                                          },
                                        )
                                      : SizedBox.shrink(),
                                ],
                              ),
                            ),
                            const Gap(32),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFAFAFA),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Other details'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                  Gap(8),
                                  Text(
                                    controller
                                            .newSpecificListingVehicleDetail
                                            .value
                                            .vehicleListing!
                                            .otherRequirements ??
                                        'Lorem ipsum dolor sit amet consectetur. Turpis nunc auctor vel amet convallis non viverra. Vel aliquam cras scelerisque rhoncus nunc sed vitae aliquet morbi.',
                                    style: TextStyle(
                                      color: Color(0xFF999999),
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Gap(32),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFAFAFA),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Availability'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    controller
                                                .newSpecificListingVehicleDetail
                                                .value
                                                .vehicleListing!
                                                .allTimeAccess ==
                                            true
                                        ? 'Yes, you have 24/7 vehicle access'.tr
                                        : 'No, you don\'t have 24/7 vehicle access'
                                            .tr,
                                    style: const TextStyle(
                                      color: Color(0xFF999999),
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Gap(32),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFAFAFA),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Term and condition for a driver'.tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 700.0),
                                      ],
                                    ),
                                  ),
                                  const Gap(8),
                                  Text(
                                    controller
                                            .newSpecificListingVehicleDetail
                                            .value
                                            .vehicleListing!
                                            .termsAndConditions ??
                                        'Lorem ipsum dolor sit amet consectetur. Turpis nunc auctor vel amet convallis non viverra. Vel aliquam cras scelerisque rhoncus nunc sed vitae aliquet morbi.',
                                    style: TextStyle(
                                      color: Color(0xFF999999),
                                      fontSize: 12,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 600.0),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Gap(32),
                            Text(
                              'Listed by'.tr,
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
                            Container(
                              padding: const EdgeInsets.only(
                                top: 12,
                                left: 12,
                                right: 17,
                                bottom: 12,
                              ),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFAFAFA),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            width: 48,
                                            height: 48,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: ClipOval(
                                              child: controller
                                                              .newSpecificListingVehicleDetail
                                                              .value
                                                              .organizationDetails
                                                              ?.profilePic !=
                                                          null &&
                                                      controller
                                                          .newSpecificListingVehicleDetail
                                                          .value
                                                          .organizationDetails!
                                                          .profilePic!
                                                          .isNotEmpty
                                                  ? CachedNetworkImage(
                                                      imageUrl: controller
                                                          .newSpecificListingVehicleDetail
                                                          .value
                                                          .organizationDetails!
                                                          .profilePic!,
                                                      fit: BoxFit.cover,
                                                      errorWidget: (context,
                                                          url, error) {
                                                        final initials =
                                                            _getInitials(controller
                                                                    .newSpecificListingVehicleDetail
                                                                    .value
                                                                    .organizationDetails
                                                                    ?.name ??
                                                                "");
                                                        return Container(
                                                          color:
                                                              Colors.grey[300],
                                                          child: Center(
                                                            child: Text(
                                                              initials,
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 18,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                      placeholder:
                                                          (context, url) {
                                                        final initials =
                                                            _getInitials(controller
                                                                    .newSpecificListingVehicleDetail
                                                                    .value
                                                                    .organizationDetails
                                                                    ?.name ??
                                                                "");
                                                        return Container(
                                                          color:
                                                              Colors.grey[300],
                                                          child: Center(
                                                            child: Text(
                                                              initials,
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 18,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    )
                                                  : Container(
                                                      color: Colors.grey[300],
                                                      child: Center(
                                                        child: Text(
                                                          _getInitials(controller
                                                                  .newSpecificListingVehicleDetail
                                                                  .value
                                                                  .organizationDetails
                                                                  ?.name ??
                                                              ""),
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            color: Colors.black,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                            ),
                                          ),

                                          // Container(
                                          //   width: 48,
                                          //   height: 48,
                                          //   decoration: ShapeDecoration(
                                          //     image: DecorationImage(
                                          //       image: controller
                                          //                   .newSpecificListingVehicleDetail
                                          //                   .value
                                          //                   .organizationDetails
                                          //                   ?.profilePic !=
                                          //               null
                                          //           ? NetworkImage(controller
                                          //                   .newSpecificListingVehicleDetail
                                          //                   .value
                                          //                   .organizationDetails!
                                          //                   .profilePic!)
                                          //               as ImageProvider<Object>
                                          //           : AssetImage(demoImage)
                                          //               as ImageProvider<
                                          //                   Object>,
                                          //       fit: BoxFit.fill,
                                          //     ),
                                          //     shape: OvalBorder(),
                                          //   ),
                                          // ),
                                          const Gap(8),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                controller.newSpecificListingVehicleDetail.value
                                                                .organizationDetails !=
                                                            null &&
                                                        controller
                                                                .newSpecificListingVehicleDetail
                                                                .value
                                                                .organizationDetails
                                                                ?.name !=
                                                            null
                                                    ? controller
                                                        .newSpecificListingVehicleDetail
                                                        .value
                                                        .organizationDetails!
                                                        .name!
                                                    : 'Lorem ipsum',
                                                style: const TextStyle(
                                                  color: Color(0xFF111111),
                                                  fontSize: 18,
                                                  fontFamily: 'Red Hat Display',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 700.0),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          )
                                        ],
                                      ),
                                      GestureDetector(
                                          onTap: () async {
                                            if (controller.requestRentalLoader
                                                    .value ||
                                                controller
                                                    .chatRentalLoader.value) {
                                            } else {
                                              await controller.requestSpecificListing(
                                                  controller
                                                      .newSpecificListingVehicleDetail
                                                      .value
                                                      .vehicleListing!
                                                      .vehicleId!
                                                      .id!,
                                                  controller
                                                      .newSpecificListingVehicleDetail
                                                      .value
                                                      .vehicleListing!
                                                      .organizationId!,
                                                  toChatScreen: true,
                                                  chatLoader: true);
                                            }
                                          },
                                          child: controller
                                                  .chatRentalLoader.value
                                              ? CircularProgressIndicator()
                                              : SvgPicture.asset(messageIcon)),
                                    ],
                                  ),
                                  const Gap(14),
                                ],
                              ),
                            ),
                            const Gap(30),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Obx(
                () => FilledButton(
                  onPressed: () async {
                    if (controller.requestRentalLoader.value ||
                        controller.chatRentalLoader.value) {
                    } else {
                      await controller
                          .requestSpecificListing(
                              controller.newSpecificListingVehicleDetail.value
                                  .vehicleListing!.vehicleId!.id!,
                              controller.newSpecificListingVehicleDetail.value
                                  .vehicleListing!.organizationId!,
                              buttonLoader: true)
                          .then(
                        (value) {
                          if (value) {
                            Get.back();
                          }
                        },
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 56),
                  ),
                  child: controller.requestRentalLoader.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text('Request vehicle'.tr),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
