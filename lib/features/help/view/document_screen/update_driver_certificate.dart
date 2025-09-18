import 'dart:developer';
import 'dart:io';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';

class UpdateDriverCertificate extends StatelessWidget {
  const UpdateDriverCertificate({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        log('value ===== ${controller.tvdeDriverPic.value}');
      },
    );
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
            vertical: kToolbarHeight - 35, horizontal: 20),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Upload your TVDE Driver Certificate",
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
                            text: "Please upload your TVDE Driver Certificate ",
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
                              controller.isTvdeDriverFileFromPhone.value == true
                                  ? Image.file(
                                      File(controller.tvdeDriverPic.value),
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * .7,
                                    )
                                  : Image.network(
                                      controller.tvdeDriverPic.value,
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * 0.7,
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
                                    controller.updateTvdeDriverPic();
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
                if (controller.isTvdeDriverFileUploading.value) {
                } else {
                  if (controller.tvdeDriverPic.value ==
                      controller.authenticationController.driverModel.value
                          .documents!.tevdCertificate!.url!) {
                    showSnackBar(
                        Get.context!, 'Atleast make any change to update');
                  } else {
                    controller.uploadTvdeDocuments().then(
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
              child: Obx(() => controller.isTvdeDriverFileUploading.value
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
