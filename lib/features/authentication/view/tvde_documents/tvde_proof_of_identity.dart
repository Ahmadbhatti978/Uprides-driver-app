import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_criminal_record.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_certificate.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_license.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';
import '../../../../util/colors.dart';
import '../../controller/authentication_controller.dart';

class TvdeProofOfIdentity extends StatelessWidget {
  const TvdeProofOfIdentity({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.uploadDocuments.value ||
              authController.uploadingDocuments.isNotEmpty,
          showLogoutDialog: !(Get.key.currentState?.canPop() ?? false),
        ),
        body: Padding(
          padding: EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 30),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Proof of Identity'.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 600.0),
                          ],
                        ),
                      ),
                      Gap(8),
                      Text(
                        'You can upload the alternative from the drop-down below only if you do not have the Residence Permit.'
                            .tr,
                        style: TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 15,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                      Gap(27),
                      Text(
                        'Front side'.tr,
                        style: TextStyle(
                          color: Color.fromRGBO(119, 119, 119, 1),
                          fontFamily: 'Open',
                          fontSize: 14,
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                      Gap(8),
                      Obx(
                        () => authController.tvdeProofOfIdentity.value != null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  authController.tvdeProofOfIdentity.value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'pdf' ||
                                          authController.tvdeProofOfIdentity
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'doc' ||
                                          authController.tvdeProofOfIdentity
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'docx' ||
                                          authController.tvdeProofOfIdentity
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'txt'
                                      ? Column(
                                          children: [
                                            Stack(
                                              children: [
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                      .size
                                                      .width,
                                                  height: 200,
                                                  child: authController
                                                              .tvdeProofOfIdentity
                                                              .value!
                                                              .path
                                                              .split('.')
                                                              .last
                                                              .toLowerCase() ==
                                                          'pdf'
                                                      ? Image.asset(pdfImage)
                                                      : authController
                                                                      .tvdeProofOfIdentity
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'doc' ||
                                                              authController
                                                                      .tvdeProofOfIdentity
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'docx'
                                                          ? Icon(
                                                              FontAwesomeIcons
                                                                  .fileWord,
                                                              size: 30,
                                                            )
                                                          : Icon(
                                                              FontAwesomeIcons
                                                                  .file,
                                                              size: 30,
                                                            ),
                                                ),
                                                Positioned(
                                                  top: 0,
                                                  right: 0,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      authController
                                                          .tvdeProofOfIdentity
                                                          .value = null;
                                                      authController
                                                          .tvdeProofOfIdentity
                                                          .refresh();
                                                    },
                                                    child: Container(
                                                      decoration: ShapeDecoration(
                                                          color: Colors.black,
                                                          shape:
                                                              CircleBorder()),
                                                      padding:
                                                          EdgeInsets.all(6.0),
                                                      child: Icon(
                                                        Icons.close,
                                                        color: Colors.white,
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Gap(12),
                                            Text(
                                              authController.tvdeProofOfIdentity
                                                  .value!.path
                                                  .split('/')
                                                  .last,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 500.0),
                                                ],
                                              ),
                                            ),
                                          ],
                                        )
                                      : Stack(
                                          children: [
                                            Container(
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              height: 200,
                                              decoration: ShapeDecoration(
                                                image: DecorationImage(
                                                  image: FileImage(
                                                      authController
                                                          .tvdeProofOfIdentity
                                                          .value!),
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(
                                                      width: 2,
                                                      color: Colors.white),
                                                ),
                                                shadows: [
                                                  BoxShadow(
                                                    color: Color(0x1E000000),
                                                    blurRadius: 33,
                                                    offset: Offset(4, 4),
                                                    spreadRadius: 0,
                                                  )
                                                ],
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
                                              child: GestureDetector(
                                                onTap: () {
                                                  authController
                                                      .tvdeProofOfIdentity
                                                      .value = null;
                                                  authController
                                                      .tvdeProofOfIdentity
                                                      .refresh();
                                                },
                                                child: Container(
                                                  decoration: ShapeDecoration(
                                                      color: Colors.black,
                                                      shape: CircleBorder()),
                                                  padding: EdgeInsets.all(6.0),
                                                  child: Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                    size: 16,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                ],
                              )
                            : GestureDetector(
                                onTap: () async {
                                  if (authController.uploadDocuments.value ||
                                      authController
                                          .uploadingDocuments.isNotEmpty) {
                                  } else {
                                    final value =
                                        await dialogImageOption(Get.context!);
                                    authController.tvdeProofOfIdentity.value =
                                        value;
                                    authController.tvdeProofOfIdentity
                                        .refresh();
                                  }
                                },
                                child: DottedBorder(
                                  dashPattern: const [10, 2.5, 9, 3],
                                  color: const Color(0xFFDDDDDD),
                                  borderType: BorderType.RRect,
                                  radius: const Radius.circular(12),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 35),
                                  child: SizedBox(
                                    width: double.maxFinite,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.cloud_upload_sharp,
                                          color: Colorx.primary,
                                          size: 28,
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          'Upload file'.tr,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                      ),
                      Gap(20),
                      Text(
                        'Back side'.tr,
                        style: TextStyle(
                          color: Color.fromRGBO(119, 119, 119, 1),
                          fontFamily: 'Open',
                          fontSize: 14,
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                      Gap(8),
                      Obx(
                        () => authController.tvdeProofOfIdentityBack.value !=
                                null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  authController.tvdeProofOfIdentityBack.value!
                                                  .path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'pdf' ||
                                          authController.tvdeProofOfIdentityBack
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'doc' ||
                                          authController.tvdeProofOfIdentityBack
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'docx' ||
                                          authController.tvdeProofOfIdentityBack
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'txt'
                                      ? Column(
                                          children: [
                                            Stack(
                                              children: [
                                                SizedBox(
                                                  width: MediaQuery.of(context)
                                                      .size
                                                      .width,
                                                  height: 200,
                                                  child: authController
                                                              .tvdeProofOfIdentityBack
                                                              .value!
                                                              .path
                                                              .split('.')
                                                              .last
                                                              .toLowerCase() ==
                                                          'pdf'
                                                      ? Image.asset(pdfImage)
                                                      : authController
                                                                      .tvdeProofOfIdentityBack
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'doc' ||
                                                              authController
                                                                      .tvdeProofOfIdentityBack
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'docx'
                                                          ? Icon(
                                                              FontAwesomeIcons
                                                                  .fileWord,
                                                              size: 30,
                                                            )
                                                          : Icon(
                                                              FontAwesomeIcons
                                                                  .file,
                                                              size: 30,
                                                            ),
                                                ),
                                                Positioned(
                                                  top: 0,
                                                  right: 0,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      authController
                                                          .tvdeProofOfIdentityBack
                                                          .value = null;
                                                      authController
                                                          .tvdeProofOfIdentityBack
                                                          .refresh();
                                                    },
                                                    child: Container(
                                                      decoration: ShapeDecoration(
                                                          color: Colors.black,
                                                          shape:
                                                              CircleBorder()),
                                                      padding:
                                                          EdgeInsets.all(6.0),
                                                      child: Icon(
                                                        Icons.close,
                                                        color: Colors.white,
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Gap(12),
                                            Text(
                                              authController
                                                  .tvdeProofOfIdentityBack
                                                  .value!
                                                  .path
                                                  .split('/')
                                                  .last,
                                              style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 14,
                                                fontFamily: 'Red Hat Display',
                                                fontVariations: [
                                                  FontVariation('wght', 500.0),
                                                ],
                                              ),
                                            ),
                                          ],
                                        )
                                      : Stack(
                                          children: [
                                            Container(
                                              width: MediaQuery.of(context)
                                                  .size
                                                  .width,
                                              height: 200,
                                              decoration: ShapeDecoration(
                                                image: DecorationImage(
                                                  image: FileImage(authController
                                                      .tvdeProofOfIdentityBack
                                                      .value!),
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  side: BorderSide(
                                                      width: 2,
                                                      color: Colors.white),
                                                ),
                                                shadows: [
                                                  BoxShadow(
                                                    color: Color(0x1E000000),
                                                    blurRadius: 33,
                                                    offset: Offset(4, 4),
                                                    spreadRadius: 0,
                                                  )
                                                ],
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
                                              child: GestureDetector(
                                                onTap: () {
                                                  authController
                                                      .tvdeProofOfIdentityBack
                                                      .value = null;
                                                  authController
                                                      .tvdeProofOfIdentityBack
                                                      .refresh();
                                                },
                                                child: Container(
                                                  decoration: ShapeDecoration(
                                                      color: Colors.black,
                                                      shape: CircleBorder()),
                                                  padding: EdgeInsets.all(6.0),
                                                  child: Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                    size: 16,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                ],
                              )
                            : GestureDetector(
                                onTap: () async {
                                  if (authController.uploadDocuments.value ||
                                      authController
                                          .uploadingDocuments.isNotEmpty) {
                                  } else {
                                    final value =
                                        await dialogImageOption(Get.context!);
                                    authController
                                        .tvdeProofOfIdentityBack.value = value;
                                    authController.tvdeProofOfIdentityBack
                                        .refresh();
                                  }
                                },
                                child: DottedBorder(
                                  dashPattern: const [10, 2.5, 9, 3],
                                  color: const Color(0xFFDDDDDD),
                                  borderType: BorderType.RRect,
                                  radius: const Radius.circular(12),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 35),
                                  child: SizedBox(
                                    width: double.maxFinite,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.cloud_upload_sharp,
                                          color: Colorx.primary,
                                          size: 28,
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          'Upload file'.tr,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Color(0xFF777777),
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                      ),
                      Gap(20),
                      Divider(
                        color: Color.fromRGBO(221, 221, 221, 1),
                      ),
                      Gap(32),
                      // TODO: commented this for later use
                      // Text(
                      //   'Other alternatives'.tr,
                      //   style: TextStyle(
                      //     color: Colors.black,
                      //     fontSize: 20,
                      //     fontFamily: 'Red Hat Display',
                      //     fontVariations: [
                      //       FontVariation('wght', 600.0),
                      //     ],
                      //   ),
                      // ),
                      // Gap(32),
                      // Container(
                      //   height: 48,
                      //   width: double.infinity,
                      //   color: Color(0xFFEEEEEE),
                      //   padding: EdgeInsets.symmetric(horizontal: 16),
                      //   child: Obx(
                      //     () => DropdownButtonHideUnderline(
                      //       child: DropdownButton<String>(
                      //         isExpanded: true,
                      //         dropdownColor: Colors.white,
                      //         value: authController.selectedTvdeProofCertificate
                      //             .value, // Selected item
                      //         items:
                      //             authController.tvdeProofCertificateAlternative
                      //                 .map((item) => DropdownMenuItem<String>(
                      //                       value: item,
                      //                       child: Text(item),
                      //                     ))
                      //                 .toList(),
                      //         onChanged: (value) {
                      //           if (value != null) {
                      //             authController.selectedTvdeProofCertificate
                      //                 .value = value;
                      //           }
                      //         },
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // Gap(12),
                      // GestureDetector(
                      //   onTap: () async {
                      //     if (authController.uploadDocuments.value) {
                      //     } else {
                      //       final value = await dialogImageOption(Get.context!);
                      //       authController.tvdeProofOfIdentity.value = value;
                      //       authController.tvdeProofOfIdentity.refresh();
                      //     }
                      //   },
                      //   child: Container(
                      //     padding: const EdgeInsets.symmetric(vertical: 12),
                      //     decoration: ShapeDecoration(
                      //       color: Colors.white,
                      //       shape: RoundedRectangleBorder(
                      //         side: BorderSide(
                      //             width: 1, color: Color(0xFFDDDDDD)),
                      //       ),
                      //     ),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Icon(
                      //           Icons.cloud_upload_sharp,
                      //           color: Colorx.primary,
                      //           size: 28,
                      //         ),
                      //         Gap(8),
                      //         Text(
                      //           'Upload'.tr,
                      //           style: TextStyle(
                      //             color: Colors.black,
                      //             fontSize: 15,
                      //             fontFamily: 'Open',
                      //             fontVariations: [
                      //               FontVariation('wght', 400.0),
                      //             ],
                      //           ),
                      //         )
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      // Gap(30),
                    ],
                  ),
                ),
              ),
              Obx(
                () => FilledButton(
                  onPressed: () async {
                    if (authController.uploadDocuments.value ||
                        authController.uploadingDocuments.isNotEmpty) {
                    } else if (authController.tvdeProofOfIdentity.value ==
                            null ||
                        authController
                            .tvdeProofOfIdentity.value!.path.isEmpty) {
                      showSnackBar(
                          Get.context!, 'Kindly upload front document'.tr);
                    } else if (authController.tvdeProofOfIdentityBack.value ==
                            null ||
                        authController
                            .tvdeProofOfIdentityBack.value!.path.isEmpty) {
                      showSnackBar(
                          Get.context!, 'Kindly upload back document'.tr);
                    } else {
                      authController.uploadingDocuments.add('uploading');
                      await Future.wait([
                        authController.updateDocuments(
                          apiParameter: 'document',
                          pic: authController.tvdeProofOfIdentity.value,
                          payload: {
                            'document_type': 'PROOF_OF_IDENTITY_FRONT',
                            'expiration_date': '2026-12-31',
                          },
                        ),
                        authController.updateDocuments(
                          apiParameter: 'document',
                          pic: authController.tvdeProofOfIdentityBack.value,
                          payload: {
                            'document_type': 'PROOF_OF_IDENTITY_BACK',
                            'expiration_date': '2026-12-31',
                          },
                        ),
                      ]).then(
                        (value) {
                          final allSuccess = value.every((r) => r == true);
                          if (allSuccess) {
                            authController.tvdeProofOfIdentityUploaded.value =
                                true;
                            authController.tvdeDriverNavigation([
                              MapEntry(
                                  authController
                                      .tvdeCriminalRecordUploaded.value,
                                  () =>
                                      Get.to(() => const TvdeCriminalRecord())),
                              MapEntry(
                                  authController
                                      .tvdeDriverCertificateUploaded.value,
                                  () => Get.to(
                                      () => const TvdeDriverCertificate())),
                              MapEntry(
                                  authController
                                      .tvdeDriverlicenseUploaded.value,
                                  () =>
                                      Get.to(() => const TvdeDriverLicense())),
                            ]);
                            authController.uploadingDocuments
                                .remove('uploading');
                          }
                        },
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 56),
                  ),
                  child: authController.uploadDocuments.value ||
                          authController.uploadingDocuments.isNotEmpty
                      ? Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Continue'.tr,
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
        ),
      ),
    );
  }
}
