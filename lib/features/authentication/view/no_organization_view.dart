import 'dart:developer';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/features/home/view/assignedListingVehicle_view.dart';
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/features/home/view/rentals_view.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class NoOrganizationView extends StatelessWidget {
  const NoOrganizationView({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = Get.put(HomeController());
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            noOrganizationView,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 50,
            left: 20,
            right: 40,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, ${homeController.authenticationController.newDriverModel.value.fullName?.capitalize ?? 'Alexander flamin'}',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                ),
                Gap(8),
                Text(
                  'You’re all set to start earning. Pick an option to begin.'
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
              ],
            ),
          ),
          Positioned(
            bottom: 50,
            right: 20,
            left: 20,
            child: Row(
              children: [
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width / 2, 56),
                      backgroundColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(
                          color: Color(0xFF18C4B8),
                          width: 1,
                        ),
                      ),
                    ),
                    onPressed: () async {
                      await Future.wait([
                        homeController.newGetRentalsListing(),
                        homeController.newGetAssignedVehicle(),
                      ]).then((results) async {
                        bool rentalsResult = results[0];
                        bool assignedVehicleResult = results[1];

                        if (rentalsResult && assignedVehicleResult) {
                          final assignedVehicle =
                              homeController.newAssignedVehicle.value;
                          if (assignedVehicle.assignmentDetails?.id != null) {
                            Get.to(() => const AssignedlistingvehicleView());
                          } else {
                            Get.to(() => const RentalsView());
                          }
                        } else {
                          if (!rentalsResult) {
                            print("Error getting rentals listing");
                          }
                          if (!assignedVehicleResult) {
                            print("Error getting assigned vehicle");
                          }
                        }
                      });
                    },
                    child: Text(
                      'View listings'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF18C4B8),
                        fontSize: 18,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                  ),
                ),
                Gap(16),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width / 2, 56),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(
                          color: Color(0xFF18C4B8),
                          width: 1,
                        ),
                      ),
                    ),
                    onPressed: () {
                      Get.to(() => const HomeBottomNavigationView());
                    },
                    child: Text(
                      'Go home'.tr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF18C4B8),
                        fontSize: 18,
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
          ),
        ],
      ),
    );
  }
}
