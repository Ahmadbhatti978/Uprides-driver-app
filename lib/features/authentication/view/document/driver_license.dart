import 'dart:io';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class DriverLicense extends StatelessWidget {
  const DriverLicense({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
    return Scaffold(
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
                    IconButton.filledTonal(
                        onPressed: () => Navigator.pop(context),

                        //   style: IconButton.styleFrom(foregroundColor: Colors.black),
                        icon: const Icon(Icons.arrow_back_ios_rounded)),
                    const Gap(20),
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
                          onChanged: (value) =>
                              authController.licenseNumber!.value = value,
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
                              authController.updateLicenseExpiry();
                            },
                            decoration: InputDecoration(
                                hintStyle: TextStyle(
                                  color: authController
                                          .licenseExpiryDate!.isNotEmpty
                                      ? Colors.black
                                      : null,
                                ),
                                hintText:
                                    authController.licenseExpiryDate!.isNotEmpty
                                        ? DateFormat('dd/MM/yyyy').format(
                                            DateTime.parse(authController
                                                .licenseExpiryDate!.value),
                                          )
                                        : "Document vaidity (DDMMYYYY)",
                                suffixIcon: const Icon(Icons.calendar_today)),
                          )),
                    ),
                    const Gap(32),
                    Obx(
                      () => authController.driversLicense!.isEmpty
                          ? InkWell(
                              onTap: () {
                                authController.updateDriversLicense();
                              },
                              child: DottedBorder(
                                dashPattern: const [10, 2.5, 9, 3],
                                color: const Color(0xFFDDDDDD),
                                borderType: BorderType.RRect,
                                radius: const Radius.circular(12),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 35),
                                child: const SizedBox(
                                  width: double.maxFinite,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.cloud_upload_sharp,
                                        color: Colorx.primary,
                                        size: 28,
                                      ),
                                      Gap(10),
                                      Text('Upload file',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontVariations: <FontVariation>[
                                              FontVariation('wght', 520.0)
                                            ],
                                            fontSize: 16,
                                            height: 0.08,
                                          )),
                                    ],
                                  ),
                                ),
                              ),
                            )
                          : Center(
                              child: SizedBox(
                                height: Get.size.height * 0.58,
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(),
                                    Image.file(
                                      File(authController
                                                  .driversLicense!.value ??
                                              '') ??
                                          File(""),
                                      fit: BoxFit.fitWidth,
                                      height: Get.size.height * 0.40,
                                      width: Get.size.width * .7,
                                    ),
                                    Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 22),
                                        child: TextButton(
                                            onPressed: () {
                                              authController
                                                  .updateDriversLicense();
                                            },
                                            child: const Column(
                                              children: [
                                                Text("Upload File",
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      color: Colors.black,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontVariations: <FontVariation>[
                                                        FontVariation(
                                                            'wght', 740.0)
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
                                            ))),
                                  ],
                                ),
                              ),
                            ),
                    ),
                    // const Spacer(),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                if (authController.isDriversLicenseVerified!.value == false ||
                    authController.licenseExpiryDate!.isEmpty ||
                    authController.licenseNumber!.isEmpty) {
                  showGetxSnackBar('Error', 'Upload image and fill all fields');
                } else {
                  Get.back();
                }
              },
              style: FilledButton.styleFrom(
                backgroundColor: Colors.black,
                fixedSize: Size(Get.size.width, 56),
              ),
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
