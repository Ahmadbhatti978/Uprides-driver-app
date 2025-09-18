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

class ProofIdentity extends StatelessWidget {
  const ProofIdentity({super.key});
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
                        hintText: "Select Certificate of Registration",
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
                          authController.updateProofOfIdentityDocType(value!);
                        },
                      ),
                    ),
                    Obx(
                      () => authController.proofOfIdentity!.isEmpty
                          ? InkWell(
                              onTap: () {
                                authController.updateProofOfIdentity();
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
                                    File(authController
                                                .proofOfIdentity!.value ??
                                            '') ??
                                        File(""),
                                    //   fit: BoxFit.fitWidth,
                                    height: Get.size.height * 0.40,
                                    width: Get.size.width * .7,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 22),
                                    child: TextButton(
                                      onPressed: () {
                                        authController.updateProofOfIdentity();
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
                    // const Spacer(),
                  ],
                ),
              ),
            ),
            FilledButton(
              onPressed: () {
                if (authController.isProofOfIdentityVerified!.value == false ||
                    authController.proofOfIdentityDocType!.isEmpty) {
                  showGetxSnackBar('Error', 'Upload image and document type');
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
