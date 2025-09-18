import 'dart:developer';
import 'dart:io';

import 'package:bold_driver/features/home/controller/home_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';

class UpdateDriverProof extends StatelessWidget {
  const UpdateDriverProof({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        log('value ===== ${controller.proofOfIdentityDocType.value}');
        log('value ===== ${controller.proofOfIdentity.value}');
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
                    const Text("Upload your Proof of Identity",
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
                            text:
                                "Please upload your Certificate of Registration of EU Citizen or valid Residence Permit/Authorization ",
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
                    Padding(
                      padding: const EdgeInsets.only(top: 32, bottom: 36),
                      child: DropdownMenu<String>(
                        inputDecorationTheme: const InputDecorationTheme(
                            hintStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontFamily: 'Open',
                              height: 0,
                            ),
                            fillColor: Color(0xFFEEEEEE),
                            filled: true,
                            outlineBorder: BorderSide(),
                            border: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            errorBorder: InputBorder.none,
                            disabledBorder: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 16)),
                        menuStyle: const MenuStyle(
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(8)),
                                  side: BorderSide.none),
                            ),
                            backgroundColor:
                                WidgetStatePropertyAll(Color(0xFFEEEEEE))),
                        width: Get.size.width - horizontalSpacing * 2,
                        hintText:
                            controller.proofOfIdentityDocType.value.isEmpty
                                ? "Select Certificate of Registration"
                                : controller.proofOfIdentityDocType.value,
                        selectedTrailingIcon:
                            const Icon(Icons.keyboard_arrow_up_rounded),
                        trailingIcon:
                            const Icon(Icons.keyboard_arrow_down_rounded),
                        dropdownMenuEntries: const [
                          DropdownMenuEntry(
                              value: 'GID',
                              label: "GID (Government Issued Identity)"),
                          DropdownMenuEntry(
                              value: 'PASSPORT', label: "PASSPORT"),
                        ],
                        onSelected: (value) {
                          print('value is $value');
                          controller.updateProofOfIdentityDocType(value!);
                        },
                      ),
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
                            controller.isProofOfIdentityFromPhone.value
                                ? Image.file(
                                    File(controller.proofOfIdentity.value),
                                    //   fit: BoxFit.fitWidth,
                                    height: Get.size.height * 0.40,
                                    width: Get.size.width * .7,
                                  )
                                : Image.network(
                                    controller.proofOfIdentity.value,
                                    //   fit: BoxFit.fitWidth,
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
                                    errorBuilder: (context, error, stackTrace) {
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
                              padding: const EdgeInsets.symmetric(vertical: 22),
                              child: TextButton(
                                onPressed: () {
                                  controller.updateProofOfIdentity();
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
                      )),
                    ),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                if (controller.isProofOfIdentityUploading.value) {
                } else {
                  if (controller.proofOfIdentityDocType.value ==
                          controller
                              .authenticationController
                              .driverModel
                              .value
                              .documents!
                              .proofOfIdentity!
                              .attributes!
                              .proofOfIdentityDocType &&
                      controller.proofOfIdentity.value ==
                          controller.authenticationController.driverModel.value
                              .documents!.proofOfIdentity!.url) {
                    showSnackBar(
                        Get.context!, 'Atleast make any change to update');
                  } else {
                    controller.uploadProofDocuments().then(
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
              child: Obx(
                () => controller.isDriverLicenseFileUploading.value
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
