import 'dart:developer';
import 'dart:io';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../util/consts.dart';

class UpdateDriverLicense extends StatelessWidget {
  const UpdateDriverLicense({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        log('value ===== ${controller.licenseNumber.text}');
        log('value ===== ${controller.licenseExpiryDate.value}');
        log('value ===== ${controller.driversLicense.value}');
      },
    );
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: horizontalSpacing,
          vertical: kToolbarHeight - 35,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Upload your  Driver’s License ",
                        style: TextStyle(
                            fontSize: 19.5,
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 540.0),
                            ],
                            wordSpacing: -0.4,
                            letterSpacing: 0)),
                    const Gap(8),
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "Please upload your Driver’s License ",
                            style: TextStyle(
                                fontSize: 14,
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 440.0),
                                ],
                                color: Color.fromRGBO(137, 137, 137, 1)),
                          ),
                          TextSpan(
                            text: "Valid until February 29, 2028",
                            style: TextStyle(
                                fontSize: 14,
                                fontVariations: <FontVariation>[
                                  FontVariation('wght', 520),
                                ],
                                color: Color.fromRGBO(137, 137, 137, 1)),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                        padding: const EdgeInsets.only(
                          top: 32,
                        ),
                        child: TextField(
                          controller: controller.licenseNumber,
                          decoration: const InputDecoration(
                            hintText: "Enter License Number",
                          ),
                        )),
                    Obx(
                      () => Padding(
                        padding: const EdgeInsets.only(
                          top: 24,
                        ),
                        child: TextField(
                          readOnly: true,
                          onTap: () {
                            controller.updateLicenseExpiry();
                          },
                          decoration: InputDecoration(
                              hintStyle: TextStyle(
                                color: controller.licenseExpiryDate.isNotEmpty
                                    ? Colors.black
                                    : null,
                              ),
                              hintText: controller.licenseExpiryDate.isNotEmpty
                                  ? DateFormat('dd/MM/yyyy').format(
                                      DateTime.parse(
                                          controller.licenseExpiryDate.value),
                                    )
                                  : "Document vaidity (DDMMYYYY)",
                              suffixIcon: const Icon(Icons.calendar_today)),
                        ),
                      ),
                    ),
                    const Gap(32),
                    Obx(
                      () => Center(
                        child: SizedBox(
                          height: Get.size.height * 0.58,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(),
                              controller.isDriverLicenseFileFromPhone.value
                                  ? Image.file(
                                      File(controller.driversLicense.value),
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * .7,
                                    )
                                  : Image.network(
                                      controller.driversLicense.value,
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * .7,
                                      loadingBuilder:
                                          (context, child, loadingProgress) {
                                        if (loadingProgress == null) {
                                          return child; // The image has loaded successfully
                                        }
                                        return Center(
                                          child: CircularProgressIndicator(
                                            value: loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                                : null,
                                          ),
                                        );
                                      },
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Container(
                                          height: Get.size.height * 0.40,
                                          width: Get.size.width * 0.7,
                                          color: Colors.grey[200],
                                          child: const Icon(
                                            Icons.error,
                                            color: Colors.red,
                                            size: 50,
                                          ),
                                        );
                                      },
                                    ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 22),
                                child: TextButton(
                                  onPressed: () {
                                    controller.updateDriversLicense();
                                  },
                                  child: const Column(
                                    children: [
                                      Text("Upload File",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w600,
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 740.0)
                                            ],
                                            fontSize: 18,
                                          )),
                                      SizedBox(
                                        width: 90,
                                        child: Divider(
                                          height: 5,
                                          thickness: 2,
                                          color: Colors.black,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                if (controller.isDriverLicenseFileUploading.value) {
                } else {
                  if (controller.licenseNumber.text.isEmpty) {
                    showSnackBar(Get.context!, 'Please enter license number');
                  } else if (controller.licenseNumber.text ==
                          controller.authenticationController.driverModel.value
                              .documents!.license!.attributes!.licenseNumber &&
                      controller.licenseExpiryDate.value ==
                          controller.authenticationController.driverModel.value
                              .documents!.license!.attributes!.licenseExpiry!
                              .toString() &&
                      controller.driversLicense.value ==
                          controller.authenticationController.driverModel.value
                              .documents!.license!.url) {
                    showSnackBar(
                        Get.context!, 'Atleast make any change to update');
                  } else {
                    controller.uploadLicenseDocuments().then(
                      (value) {
                        if (value) {
                          Get.back();
                        }
                      },
                    );
                  }
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.black,
                fixedSize: Size(Get.size.width, 56),
              ),
              child: Obx(() => controller.isDriverLicenseFileUploading.value
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: Colors.white,
                      ),
                    )
                  : const Text("Submit")),
            ),
          ],
        ),
      ),
    );
  }
}
