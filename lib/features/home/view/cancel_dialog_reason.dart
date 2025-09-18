import 'dart:async';
import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

Future<String?> showCancelRideDialog() async {
  final controller = Get.find<HomeController>();
  Completer<String?> completer = Completer<String?>();

  Get.dialog(
    AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.only(left: 24.0, right: 24.0, top: 24.0),
      insetPadding: const EdgeInsets.all(24.0),
      title: Text(
        'Select a reason to cancel'.tr,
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
                reason.tr,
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
                controller.selectedReason.value = value!;
              },
              activeColor: Colors.teal,
            ),
          );
        }).toList(),
      ),
      actions: [
        Row(
          children: [
            Flexible(
              child: FilledButton(
                onPressed: () async {
                  Get.back(closeOverlays: true); // Close the dialog
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Color(0xffEEEEEE),
                  fixedSize: Size(Get.width / 2, 56),
                ),
                child: Text(
                  'Close'.tr,
                  style: TextStyle(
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
            Gap(16),
            Flexible(
              child: FilledButton(
                onPressed: () async {
                  if (controller.selectedReason.value.isEmpty) {
                    showGetxSnackBar(
                        'Note'.tr, 'Select reason to cancel ride'.tr);
                  } else {
                    Get.back(closeOverlays: true); // Close the dialog
                    completer.complete(controller.selectedReason.value);
                  } // Return selected reason
                },
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.width / 2, 56),
                ),
                child: Text(
                  'Cancel ride'.tr,
                  style: TextStyle(
                    color: Colors.white,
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
      ],
    ),
  );

  return completer.future;
}
