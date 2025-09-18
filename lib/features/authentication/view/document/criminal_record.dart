import 'dart:io';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CriminalRecord extends StatelessWidget {
  const CriminalRecord({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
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
                    // IconButton.filledTonal(
                    //     onPressed: () => Navigator.pop(context),

                    //     //   style: IconButton.styleFrom(foregroundColor: Colors.black),
                    //     icon: const Icon(Icons.arrow_back_ios_rounded)),
                    // const Gap(20),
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
                              authController.updateCriminalRecordExpiryData();
                            },
                            decoration: InputDecoration(
                                hintStyle: TextStyle(
                                  color: authController
                                          .criminalRecordExpiryDate!.isNotEmpty
                                      ? Colors.black
                                      : null,
                                ),
                                hintText: authController
                                        .criminalRecordExpiryDate!.isNotEmpty
                                    ? DateFormat('dd/MM/yyyy').format(
                                        DateTime.parse(authController
                                            .criminalRecordExpiryDate!.value))
                                    : "Document vaidity (DDMMYYYY)",
                                suffixIcon: const Icon(Icons.calendar_today)),
                          )),
                    ),
                    Obx(
                      () => authController.criminalRecord!.isEmpty
                          ? InkWell(
                              onTap: () {
                                authController.updateCriminalRecord();
                              },
                              child: DottedBorder(
                                dashPattern: const [10, 5.5, 9, 6],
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
                                    File(authController.criminalRecord!.value ??
                                            '') ??
                                        File(""),
                                    fit: BoxFit.fitWidth,
                                    height: Get.size.height * 0.40,
                                    width: Get.size.width * .8,
                                  ),
                                  Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 22),
                                      child: TextButton(
                                          onPressed: () {
                                            authController
                                                .updateCriminalRecord();
                                          },
                                          child: const Column(
                                            children: [
                                              Text("Upload File",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.w600,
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
                            )),
                    ),
                    // const Spacer(),
                  ],
                ),
              ),
            ),
            FilledButton(
                onPressed: () {
                  if (authController.isCriminalRecordVerified!.value == false &&
                      authController.criminalRecordExpiryDate!.isEmpty) {
                    showGetxSnackBar('Error', 'Upload image and expiry date');
                  } else {
                    Get.back();
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.black,
                  fixedSize: Size(Get.size.width, 56),
                ),
                child: const Text("Submit"))
          ],
        ),
      ),
    );
  }
}
