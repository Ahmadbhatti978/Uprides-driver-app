import 'package:bold_driver/features/Intracity/controller/intracity_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/specificintercitydetail_model.dart';

void showCancelDialog() {
  final controller = Get.put(IntracityController());

  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0),
      insetPadding: const EdgeInsets.all(24.0),
      title: const Text(
        'Select a reason to cancel',
        style: TextStyle(
          color: Colors.black,
          fontSize: 20,
          fontFamily: 'Red Hat Display',
          fontVariations: [
            FontVariation('wght', 600.0),
          ],
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: controller.reasons.map((reason) {
          return Obx(
            () => RadioListTile<String>(
              contentPadding: EdgeInsets.zero,
              visualDensity: const VisualDensity(
                horizontal: -4.0,
                vertical: -4.0,
              ),
              value: reason,
              groupValue: controller.selectedReason.value,
              title: Text(
                reason,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Open',
                  fontVariations: [
                    FontVariation('wght', 400.0),
                  ],
                ),
              ),
              onChanged: (value) {
                print('value ======== $value');
                controller.setSelectedReason(value!);
              },
              activeColor: Colors.teal,
            ),
          );
        }).toList(),
      ),
      actions: [
        FilledButton(
          onPressed: () async {
            Get.back();
            await controller
                .cancelRide(controller.specificIntercityDetail.value.ride!.id!,
                    controller.selectedReason.value)
                .then((value) async {
              if (value) {
                Get.back();
                await controller.updateRides();
                controller.selectedReason.value = '';
                controller.specificIntercityDetail.value =
                    SpecificIntercityRideModel();
              }
            });
          },
          style: FilledButton.styleFrom(
            fixedSize: Size(Get.width, 48),
          ),
          child: const Text('Cancel intercity'),
        ),
      ],
    ),
  );
}
