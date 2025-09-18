import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../controller/home_controller.dart';
import 'rentals_view.dart';

class AssignedlistingvehicleView extends StatelessWidget {
  const AssignedlistingvehicleView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    return Scaffold(
      appBar: ScreensAppbar(title: 'Listings'.tr),
      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Gap(60),
                Text(
                  'Your assigned vehicle'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                ),
                const Gap(33),
                SizedBox(
                  height: 175,
                  child: controller.newAssignedVehicle.value.assignmentDetails
                              ?.vehicleId?.vehicleImage !=
                          null
                      ? Image.network(
                          controller.newAssignedVehicle.value.assignmentDetails!
                              .vehicleId!.vehicleImage!,
                          fit: BoxFit.cover, // Ensures better image scaling
                          errorBuilder: (context, error, stackTrace) =>
                              Image.asset(demoImage), // Handles loading errors
                        )
                      : Image.asset(demoImage, fit: BoxFit.cover),
                ),
                const Gap(20),
                Text(
                  (controller.newAssignedVehicle.value.assignmentDetails
                                  ?.vehicleId?.brandName !=
                              null &&
                          controller.newAssignedVehicle.value.assignmentDetails
                                  ?.vehicleId?.vehicleModel !=
                              null)
                      ? '${controller.newAssignedVehicle.value.assignmentDetails!.vehicleId!.brandName} '
                          '${controller.newAssignedVehicle.value.assignmentDetails!.vehicleId!.vehicleModel}'
                      : 'Demo Name',
                  style: const TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 600.0),
                    ],
                  ),
                ),
                const Gap(100),
                FilledButton(
                  onPressed: () {
                    controller.page.value = 1;
                    controller.page.refresh();
                    controller.selectedVehicleType.value = null;
                    controller.selectedFuelType.value = null;
                    controller.selectedSortOption.value = null;
                    controller.selectedAreaOption.value = null;
                    Get.to(() => const RentalsView());
                  },
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 56),
                  ),
                  child: Text(
                    'Change Vehicle'.tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 700.0),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
