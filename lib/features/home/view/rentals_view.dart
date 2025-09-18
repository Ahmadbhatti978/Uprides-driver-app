import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/model/new_allisting_model.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RentalsView extends StatelessWidget {
  const RentalsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Obx(
      () => Scaffold(
        backgroundColor: const Color.fromRGBO(243, 243, 243, 1),
        appBar: ScreensAppbar(
          title: 'Listings'.tr,
          gobackLoader: controller.listingsLoader.value,
        ),
        body: controller.listingsLoader.value
            ? Center(
                child: CircularProgressIndicator(
                  color: Colorx.primary,
                ),
              )
            : SingleChildScrollView(
                controller: controller.listingPaginationController,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 20.0,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Obx(
                              () => customRadioSearchableDropdown(
                                options: controller.areaListOptions,
                                selectedValue:
                                    controller.selectedAreaOption.value,
                                customButton: SizedBox(
                                  height: 48,
                                  child: TextFormField(
                                    enabled: false,
                                    decoration: InputDecoration(
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 12),
                                      prefixIcon: Padding(
                                        padding: const EdgeInsets.only(
                                            left: 12, right: 8),
                                        child: SvgPicture.asset(searchIcon),
                                      ),
                                      prefixIconConstraints:
                                          const BoxConstraints(
                                              minWidth: 0, minHeight: 0),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            color: Color(0xFFEEEEEE), width: 1),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            color: Color(0xFFEEEEEE), width: 1),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                        borderSide: const BorderSide(
                                            color: Color(0xFFEEEEEE), width: 1),
                                      ),
                                      hintText:
                                          controller.selectedAreaOption.value ==
                                                  null
                                              ? 'Search car by city'.tr
                                              : controller.selectedAreaOption
                                                      .value ??
                                                  '',
                                      hintStyle: TextStyle(
                                        color: const Color(0xFF777777),
                                        fontSize: 16,
                                        fontFamily: 'Open',
                                        fontVariations: [
                                          FontVariation('wght', 400.0),
                                        ],
                                      ),
                                    ),
                                    style: TextStyle(
                                      color: const Color(0xFF777777),
                                      fontSize: 16,
                                      fontFamily: 'Open',
                                      fontVariations: [
                                        FontVariation('wght', 400.0),
                                      ],
                                    ),
                                  ),
                                ),
                                onSelected: (value) async {
                                  controller.page.value = 1;
                                  controller.page.refresh();
                                  if (value ==
                                      controller.selectedAreaOption.value) {
                                    controller.selectedAreaOption.value = null;
                                    await controller.newGetRentalsListing(
                                        vehicleType: controller
                                            .selectedVehicleType.value,
                                        fuelType:
                                            controller.selectedFuelType.value,
                                        sortBy:
                                            controller.selectedSortOption.value,
                                        city: controller
                                            .selectedAreaOption.value);
                                  } else {
                                    controller.selectedAreaOption.value = value;
                                    await controller.newGetRentalsListing(
                                        vehicleType: controller
                                            .selectedVehicleType.value,
                                        fuelType:
                                            controller.selectedFuelType.value,
                                        sortBy:
                                            controller.selectedSortOption.value,
                                        city: controller
                                            .selectedAreaOption.value);
                                  }
                                },
                              ),
                            ),
                            Gap(23),
                            Flexible(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Obx(
                                          () => Flexible(
                                            child: customRadioDropdown(
                                              options:
                                                  controller.fuelTypeOptions,
                                              selectedValue: controller
                                                  .selectedFuelType.value,
                                              customButton: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 11),
                                                decoration: ShapeDecoration(
                                                  color: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                    side: BorderSide(
                                                      width: 1,
                                                      color: const Color(
                                                          0xFFEEEEEE),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                ),
                                                child: Text(
                                                  'Fuel type'.tr,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color:
                                                        const Color(0xFF777777),
                                                    fontSize: 14,
                                                    fontFamily:
                                                        'Red Hat Display',
                                                    fontVariations: [
                                                      FontVariation(
                                                          'wght', 400.0),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              onSelected: (value) async {
                                                controller.page.value = 1;
                                                controller.page.refresh();
                                                if (value ==
                                                    controller.selectedFuelType
                                                        .value) {
                                                  controller.selectedFuelType
                                                      .value = null;
                                                  await controller
                                                      .newGetRentalsListing(
                                                          vehicleType: controller
                                                              .selectedVehicleType
                                                              .value,
                                                          fuelType: controller
                                                              .selectedFuelType
                                                              .value,
                                                          sortBy: controller
                                                              .selectedSortOption
                                                              .value,
                                                          city: controller
                                                              .selectedAreaOption
                                                              .value);
                                                } else {
                                                  controller.selectedFuelType
                                                      .value = value;
                                                  await controller
                                                      .newGetRentalsListing(
                                                          vehicleType: controller
                                                              .selectedVehicleType
                                                              .value,
                                                          fuelType: controller
                                                              .selectedFuelType
                                                              .value,
                                                          sortBy: controller
                                                              .selectedSortOption
                                                              .value,
                                                          city: controller
                                                              .selectedAreaOption
                                                              .value);
                                                }
                                              },
                                            ),
                                          ),
                                        ),
                                        Gap(16),
                                        Obx(
                                          () => Flexible(
                                            child: customRadioDropdown(
                                              options:
                                                  controller.vehicleTypeOptions,
                                              selectedValue: controller
                                                  .selectedVehicleType.value,
                                              customButton: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 23,
                                                        vertical: 11),
                                                decoration: ShapeDecoration(
                                                  color: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                    side: BorderSide(
                                                      width: 1,
                                                      color: const Color(
                                                          0xFFEEEEEE),
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                  ),
                                                ),
                                                child: Text(
                                                  'Vehicle type'.tr,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color:
                                                        const Color(0xFF777777),
                                                    fontSize: 14,
                                                    fontFamily:
                                                        'Red Hat Display',
                                                    fontVariations: [
                                                      FontVariation(
                                                          'wght', 400.0),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              onSelected: (value) async {
                                                controller.page.value = 1;
                                                controller.page.refresh();
                                                if (value ==
                                                    controller
                                                        .selectedVehicleType
                                                        .value) {
                                                  controller.selectedVehicleType
                                                      .value = null;
                                                  await controller
                                                      .newGetRentalsListing(
                                                          vehicleType: controller
                                                              .selectedVehicleType
                                                              .value,
                                                          fuelType: controller
                                                              .selectedFuelType
                                                              .value,
                                                          sortBy: controller
                                                              .selectedSortOption
                                                              .value,
                                                          city: controller
                                                              .selectedAreaOption
                                                              .value);
                                                } else {
                                                  controller.selectedVehicleType
                                                      .value = value;
                                                  await controller
                                                      .newGetRentalsListing(
                                                          vehicleType: controller
                                                              .selectedVehicleType
                                                              .value,
                                                          fuelType: controller
                                                              .selectedFuelType
                                                              .value,
                                                          sortBy: controller
                                                              .selectedSortOption
                                                              .value,
                                                          city: controller
                                                              .selectedAreaOption
                                                              .value);
                                                }
                                              },
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Obx(
                                    () => Flexible(
                                      child: customRadioDropdown(
                                        options: controller.sortingOptions,
                                        selectedValue:
                                            controller.selectedSortOption.value,
                                        customButton: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 11),
                                          clipBehavior: Clip.antiAlias,
                                          decoration: ShapeDecoration(
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                width: 1,
                                                color: const Color(0xFFEEEEEE),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SvgPicture.asset(
                                                sortIcon,
                                                color: Colors.black,
                                              ),
                                              Gap(8),
                                              Text(
                                                'Sort by'.tr,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color:
                                                      const Color(0xFF777777),
                                                  fontSize: 16,
                                                  fontFamily: 'Open',
                                                  fontVariations: [
                                                    FontVariation(
                                                        'wght', 400.0),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        onSelected: (value) async {
                                          controller.page.value = 1;
                                          controller.page.refresh();
                                          if (value ==
                                              controller
                                                  .selectedSortOption.value) {
                                            controller.selectedSortOption
                                                .value = null;
                                            await controller
                                                .newGetRentalsListing(
                                                    vehicleType: controller
                                                        .selectedVehicleType
                                                        .value,
                                                    fuelType:
                                                        controller
                                                            .selectedFuelType
                                                            .value,
                                                    sortBy:
                                                        controller
                                                            .selectedSortOption
                                                            .value,
                                                    city: controller
                                                        .selectedAreaOption
                                                        .value);
                                          } else {
                                            controller.selectedSortOption
                                                .value = value;
                                            await controller
                                                .newGetRentalsListing(
                                                    vehicleType: controller
                                                        .selectedVehicleType
                                                        .value,
                                                    fuelType:
                                                        controller
                                                            .selectedFuelType
                                                            .value,
                                                    sortBy:
                                                        controller
                                                            .selectedSortOption
                                                            .value,
                                                    city: controller
                                                        .selectedAreaOption
                                                        .value);
                                          }
                                        },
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
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 15.0,
                      ),
                      child: Obx(
                        () {
                          final listings = controller.listToDisplayRentals;

                          if (listings == null || listings.isEmpty) {
                            return Center(
                              child: Text(
                                'No listings found'.tr,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                  fontFamily: 'Red Hat Display',
                                  fontVariations: [FontVariation('wght', 500)],
                                ),
                              ),
                            );
                          }
                          return ListView.separated(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(
                                    height: 16.0,
                                  ),
                              itemCount: controller.listToDisplayRentals.length,
                              itemBuilder: (context, index) {
                                final vehicleInfo =
                                    controller.listToDisplayRentals[index];

                                return _listingContainer(vehicleInfo);
                              });
                        },
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _listingContainer(Results vehicleInfo) {
    final controller = Get.find<HomeController>();

    final rideType = vehicleInfo.vehicleId?.rideType;
    return GestureDetector(
      onTap: () async {
        await controller.newGetSpecificListing(vehicleInfo.sId ?? '').then(
          (value) {
            if (value) {}
          },
        );
      },
      child: Container(
        width: double.infinity,
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          shadows: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 4,
              offset: Offset(2, 4),
              spreadRadius: 0,
            )
          ],
        ),
        child: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: 175,
                  width: double.infinity,
                  child: vehicleInfo.vehicleImages?.front != null
                      ? CachedNetworkImage(
                          imageUrl: vehicleInfo.vehicleImages!.front!,
                          fit: BoxFit.cover,
                        )
                      : SvgPicture.asset(logo),
                ),

                if (vehicleInfo.fuelType != null)
                  Positioned(
                    right: 16,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 2),
                      decoration: ShapeDecoration(
                        color: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        vehicleInfo.vehicleId?.vehicleType ?? 'PETROL',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 700.0),
                          ],
                        ),
                      ),
                    ),
                  ),

                Positioned(
                  left: 10,
                  bottom: 8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        vehicleInfo.vehicleId != null &&
                                vehicleInfo.vehicleId!.brandName != null &&
                                vehicleInfo.vehicleId!.vehicleModel != null
                            ? '${vehicleInfo.vehicleId!.brandName}'
                            : 'Demo Name', // Fallback value
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 700.0),
                          ],
                        ),
                      ),
                      Text(
                        vehicleInfo.vehicleId?.vehicleModel ?? '2000',
                        style: TextStyle(
                          color: Color(0xFFF5F5F5),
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
                // Positioned(
                //   right: 16,
                //   bottom: 30,
                //   child: Container(
                //     padding: const EdgeInsets.all(4),
                //     decoration: ShapeDecoration(
                //       color: Color(0xFFF10A0A),
                //       shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(2)),
                //     ),
                //     child: Text(
                //       '23 rides booked',
                //       style: TextStyle(
                //         color: Colors.white,
                //         fontSize: 8,
                //         fontFamily: 'Red Hat Display',
                //         fontVariations: [
                //           FontVariation('wght', 700.0),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
              ],
            ),
            Container(
              padding: const EdgeInsets.only(
                top: 8.0,
                bottom: 13.0,
                left: 16,
                right: 8.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        (vehicleInfo.paymentModel?.toLowerCase() == 'fixed')
                            ? 'Hire'
                            : (vehicleInfo.paymentModel == null
                                ? 'Hire'
                                : 'Percentage'),
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                      const Gap(16),
                      SvgPicture.asset(personicon),
                      const Gap(4),
                      Text(
                        vehicleInfo.vehicleId?.seats.toString() ?? '0',
                        style: const TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 14,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const Text(
                        '€',
                        style: TextStyle(color: Colors.black),
                      ),
                      const Gap(8),
                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: vehicleInfo.rentalAmountWeekly != null
                                  ? '${(vehicleInfo.rentalAmountWeekly!).toStringAsFixed(1)} '
                                  : '16.2 ',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 700.0),
                                ],
                              ),
                            ),
                            TextSpan(
                              text: '/Weekly'.tr,
                              style: TextStyle(
                                color: Color(0xFF777777),
                                fontSize: 11,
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
                ],
              ),
            ),
            controller.loadMorePaginationLoader.value
                ? const Gap(16)
                : SizedBox.shrink(),
            controller.loadMorePaginationLoader.value
                ? Center(
                    child: CircularProgressIndicator(
                      color: Color.fromRGBO(24, 196, 184, 1),
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
