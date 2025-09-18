import 'dart:developer';
import 'dart:io';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../util/appbar/screens_appbar.dart';

class UpdateDriverCriminal extends StatelessWidget {
  const UpdateDriverCriminal({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        log('value ===== ${controller.criminalRecordExpiryDate.value}');
        log('value ===== ${controller.criminalRecord.value}');
      },
    );
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ScreensAppbar(title: ''),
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
                    const Text(
                        "Upload  Profile photo Approved Criminal Record without antecedents",
                        style: TextStyle(
                            fontSize: 19,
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
                            text:
                                "Please upload your  Upload  Profile photo Approved  Criminal Record without Antecedents ",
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
                                  FontVariation('wght', 530),
                                ],
                                color: Color.fromRGBO(137, 137, 137, 1)),
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () => Padding(
                          padding: const EdgeInsets.only(top: 32, bottom: 48),
                          child: TextField(
                            readOnly: true,
                            onTap: () {
                              controller.updateCriminalRecordExpiryData();
                            },
                            decoration: InputDecoration(
                              hintStyle: TextStyle(
                                color: controller
                                        .criminalRecordExpiryDate.isNotEmpty
                                    ? Colors.black
                                    : null,
                              ),
                              hintText:
                                  controller.criminalRecordExpiryDate.isNotEmpty
                                      ? DateFormat('dd/MM/yyyy').format(
                                          DateTime.parse(controller
                                              .criminalRecordExpiryDate.value))
                                      : "Document vaidity (DDMMYYYY)",
                              suffixIcon: const Icon(Icons.calendar_today),
                            ),
                          )),
                    ),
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
                              controller.isCriminalFileFromPhone.value
                                  ? Image.file(
                                      File(controller.criminalRecord.value),
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * .8,
                                    )
                                  : Image.network(
                                      controller.criminalRecord.value,
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * .8,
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
                                    controller.updateCriminalRecord();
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
                  if (controller.isCriminalFileUploading.value) {
                  } else {
                    if (controller.criminalRecordExpiryDate.value ==
                            controller
                                .authenticationController
                                .driverModel
                                .value
                                .documents!
                                .criminalRecords!
                                .attributes!
                                .criminalRecordDocExpiry
                                .toString() &&
                        controller.criminalRecord.value ==
                            controller.authenticationController.driverModel
                                .value.documents!.criminalRecords!.url) {
                      showSnackBar(
                          Get.context!, 'Atleast make any change to update');
                    } else {
                      controller.uploadCriminalDocuments().then(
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
                child: Obx(() => controller.isCriminalFileUploading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : const Text("Submit")))
          ],
        ),
      ),
    );
  }
}
