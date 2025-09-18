import 'dart:developer';

import 'package:bold_driver/features/help/controller/help_controller.dart';
import 'package:bold_driver/features/help/view/failure_sos_view.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../util/appbar/screens_appbar.dart';
import 'success_sos_view.dart';

class SosView2 extends StatelessWidget {
  const SosView2({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HelpController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ScreensAppbar(title: 'SOS'.tr),
      body: Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 16.0,
          bottom: 25.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Image.asset(
                        sosPage2,
                        width: 258,
                        height: 156,
                      ),
                    ),
                    const Gap(50),
                    Text(
                      'Send parking SOS'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 700.0),
                        ],
                      ),
                    ),
                    const Gap(32),
                    Text(
                      'Enter the blocking vehicle number'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    const Gap(16),
                    TextField(
                      controller: controller.vehicleNumberController,
                      style: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        hintText: 'Enter vehicle number'.tr,
                        hintStyle: const TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                        fillColor: const Color(0xFFF3F3F3),
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const Gap(16),
                    TextField(
                      controller: controller.vehicleColourController,
                      style: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        hintText: 'Enter vehicle colour'.tr,
                        hintStyle: const TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                        fillColor: const Color(0xFFF3F3F3),
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const Gap(32),
                    Text(
                      'Please enter the vehicle number of the vehicle that is blocking you the most.'
                          .tr,
                      style: TextStyle(
                        color: Color(0xFF777777),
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
            ),
            FilledButton(
              onPressed: () async {
                if (controller.isLoadingVehicleInfo.value) {
                } else {
                  if (controller.vehicleNumberController.text.isEmpty) {
                    showGetxSnackBar('Error', 'Kindly enter vehicle number');
                  } else if (controller.vehicleColourController.text.isEmpty) {
                    showGetxSnackBar('Error', 'Kindly enter vehicle colour');
                  } else {
                    await controller.getVehicleSosInfo().then(
                      (value) {
                        if (value == 'found') {
                          log('found');
                          Get.to(() => const SuccessSosView());
                        } else if (value == 'not found') {
                          log('not found');
                          Get.to(() => const FailureSosView());
                        } else {
                          log('failed');
                          showGetxSnackBar('Error', 'Something went wrong');
                        }
                      },
                    );
                  }
                }
              },
              style: FilledButton.styleFrom(
                fixedSize: Size(Get.width, 53),
                backgroundColor: Colors.black,
              ),
              child: Obx(
                () => controller.isLoadingVehicleInfo.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text('Send SOS'.tr),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
