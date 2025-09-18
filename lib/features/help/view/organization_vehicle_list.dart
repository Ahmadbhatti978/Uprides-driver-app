import 'dart:developer';

import 'package:bold_driver/features/help/view/leave_organization_dialog.dart';
import 'package:bold_driver/features/help/view/vehicle_detail_view.dart';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class OrganizationVehicleList extends StatelessWidget {
  const OrganizationVehicleList({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.find<HomeController>();
    return Scaffold(
      backgroundColor: Color.fromRGBO(247, 247, 247, 1),
      appBar: ScreensAppbar(title: 'Your vehicles'.tr),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: homeController.organizationVehicleScrollController,
                child: Column(
                  children: [
                    SizedBox(
                      height: 56,
                      child: TextFormField(
                        onChanged: (value) {
                          homeController.organizationVehiclePage.value = 1;
                          homeController.organizationVehicleListData.clear();

                          if (value.trim().isNotEmpty) {
                            homeController.getOrganizationVehicleList(
                              page:
                                  homeController.organizationVehiclePage.value,
                              search: value.trim(),
                            );
                          } else {
                            // Optional: Delay the fetch to avoid flicker or reset to default state
                            Future.delayed(Duration(milliseconds: 100), () {
                              homeController.getOrganizationVehicleList(
                                page: homeController
                                    .organizationVehiclePage.value,
                              );
                            });
                          }
                        },
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color.fromRGBO(243, 243, 243, 1),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 12),
                          prefixIcon: Padding(
                            padding: const EdgeInsets.only(left: 12, right: 8),
                            child: SvgPicture.asset(
                              searchIcon,
                              color: Colors.black,
                            ),
                          ),
                          prefixIconConstraints:
                              const BoxConstraints(minWidth: 0, minHeight: 0),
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
                          hintText: 'Search vehicles...'.tr,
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
                    Gap(30),
                    Obx(
                      () => homeController.organizationVehicleListData.isEmpty
                          ? Center(
                              child: Text(
                                'No vehicles found'.tr,
                                style: TextStyle(
                                  color: Colors.black,
                                ),
                              ),
                            )
                          : ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: homeController
                                  .organizationVehicleListData.length,
                              itemBuilder: (context, index) {
                                final vehicle = homeController
                                    .organizationVehicleListData[index];
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Obx(
                                      () => GestureDetector(
                                        onTap: () {
                                          homeController.selectedVehicleForRide
                                              .value = vehicle;
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 28,
                                          ),
                                          decoration: ShapeDecoration(
                                            color: const Color(0xFFF7F7F7),
                                            shape: RoundedRectangleBorder(
                                              side: homeController
                                                          .selectedVehicleForRide
                                                          .value
                                                          .id ==
                                                      vehicle.id
                                                  ? BorderSide(
                                                      width: 2,
                                                      color: Colors.black,
                                                    )
                                                  : BorderSide(
                                                      width: 0.50,
                                                      color: const Color(
                                                          0xFFDDDDDD),
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                flex: 4,
                                                child: Row(
                                                  children: [
                                                    Visibility(
                                                      visible: false,
                                                      child: SizedBox(
                                                        width: 80,
                                                        child: Image.network(
                                                          vehicle.vehicleImage ??
                                                              '',
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                    Gap(8),
                                                    Flexible(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            '${vehicle.modelYear?.split('/').last ?? '2022'} ${vehicle.brandName ?? 'Fiat'} ${vehicle.vehicleModel ?? 'Tipo'}',
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.black,
                                                              fontSize: 20,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    600.0),
                                                              ],
                                                            ),
                                                          ),
                                                          Gap(2),
                                                          Text(
                                                            'Available for ride services only'
                                                                .tr,
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style: TextStyle(
                                                              color: const Color(
                                                                  0xFF777777),
                                                              fontSize: 14,
                                                              fontFamily:
                                                                  'Open',
                                                              fontVariations: [
                                                                FontVariation(
                                                                    'wght',
                                                                    400.0),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Container(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 15,
                                                      vertical: 4),
                                                  decoration: ShapeDecoration(
                                                    color:
                                                        const Color(0x1EDD2025),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8)),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      vehicle.vehicleType ??
                                                          'Diesel'.tr,
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        color: const Color(
                                                            0xFFDD2025),
                                                        fontSize: 12,
                                                        fontFamily:
                                                            'Red Hat Display',
                                                        fontVariations: [
                                                          FontVariation(
                                                              'wght', 500.0),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (homeController
                                        .organizationVehicleLoading.value)
                                      const Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.black,
                                        ),
                                      ),
                                    Gap(16),
                                  ],
                                );
                              },
                            ),
                    )
                  ],
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: GestureDetector(
                    onTap: () => LeaveOrganizationDialog.show(
                      context,
                      homeController.vehicleInfo.value.data?.organizationDetails
                              ?.name ??
                          '',
                      homeController.authenticationController.newDriverModel
                              .value.organizationId ??
                          '',
                    ),
                    child: Text(
                      'Want to leave this fleet?'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                Obx(
                  () => homeController.organizationVehicleListData.isNotEmpty
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Gap(40),
                            FilledButton(
                              style: FilledButton.styleFrom(
                                fixedSize: Size(Get.width, 56),
                              ),
                              onPressed: () async {
                                if (homeController
                                    .switchOrganizationVehicleLoading.value) {
                                  return;
                                }
                                await homeController
                                    .switchOrganizationVehicle()
                                    .then((value) {
                                  if (value) {
                                    if (Get.routing.previous ==
                                        '/VehicleDetails') {
                                      Get.back();
                                    } else {
                                      Get.off(() => const VehicleDetails());
                                    }
                                  }
                                });
                              },
                              child: Obx(
                                () => homeController
                                        .switchOrganizationVehicleLoading.value
                                    ? const Center(
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      )
                                    : Text(
                                        'Switch to this vehicle'.tr,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontFamily: 'Red Hat Display',
                                          fontVariations: [
                                            FontVariation('wght', 400.0),
                                          ],
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        )
                      : SizedBox.shrink(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
