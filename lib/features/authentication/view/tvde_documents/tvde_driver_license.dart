import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_criminal_record.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_certificate.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_proof_of_identity.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';
import '../../../../util/colors.dart';

class TvdeDriverLicense extends StatelessWidget {
  const TvdeDriverLicense({super.key});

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
                        'Driving licence'.tr,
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
                        'You can upload the alternative from the drop-down below only if you do not have the TVDE certificate.'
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
                        () => authController.tvdeDriverLicense.value != null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  authController.tvdeDriverLicense.value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'pdf' ||
                                          authController
                                                  .tvdeDriverLicense.value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'doc' ||
                                          authController
                                                  .tvdeDriverLicense.value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'docx' ||
                                          authController
                                                  .tvdeDriverLicense.value!.path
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
                                                              .tvdeDriverLicense
                                                              .value!
                                                              .path
                                                              .split('.')
                                                              .last
                                                              .toLowerCase() ==
                                                          'pdf'
                                                      ? Image.asset(pdfImage)
                                                      : authController
                                                                      .tvdeDriverLicense
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'doc' ||
                                                              authController
                                                                      .tvdeDriverLicense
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
                                                          .tvdeDriverLicense
                                                          .value = null;
                                                      authController
                                                          .tvdeDriverLicense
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
                                                  .tvdeDriverLicense.value!.path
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
                                          // clipBehavior: Clip.none,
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
                                                          .tvdeDriverLicense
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
                                                      .tvdeDriverLicense
                                                      .value = null;
                                                  authController
                                                      .tvdeDriverLicense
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
                                    authController.tvdeDriverLicense.value =
                                        value;
                                    authController.tvdeDriverLicense.refresh();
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
                        () => authController.tvdeDriverLicenseBack.value != null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  authController.tvdeDriverLicenseBack.value!
                                                  .path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'pdf' ||
                                          authController.tvdeDriverLicenseBack
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'doc' ||
                                          authController.tvdeDriverLicenseBack
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'docx' ||
                                          authController.tvdeDriverLicenseBack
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
                                                              .tvdeDriverLicenseBack
                                                              .value!
                                                              .path
                                                              .split('.')
                                                              .last
                                                              .toLowerCase() ==
                                                          'pdf'
                                                      ? Image.asset(pdfImage)
                                                      : authController
                                                                      .tvdeDriverLicenseBack
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'doc' ||
                                                              authController
                                                                      .tvdeDriverLicenseBack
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
                                                          .tvdeDriverLicenseBack
                                                          .value = null;
                                                      authController
                                                          .tvdeDriverLicenseBack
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
                                                  .tvdeDriverLicenseBack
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
                                                  image: FileImage(
                                                      authController
                                                          .tvdeDriverLicenseBack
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
                                                      .tvdeDriverLicenseBack
                                                      .value = null;
                                                  authController
                                                      .tvdeDriverLicenseBack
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
                                    authController.tvdeDriverLicenseBack.value =
                                        value;
                                    authController.tvdeDriverLicenseBack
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
                      //   child: Column(
                      //     mainAxisAlignment: MainAxisAlignment.center,
                      //     crossAxisAlignment: CrossAxisAlignment.start,
                      //     children: [
                      //       Text(
                      //         'Document replacement guide',
                      //         style: TextStyle(
                      //           color: Colors.black,
                      //           fontSize: 15,
                      //           fontFamily: 'Open',
                      //           fontVariations: [
                      //             FontVariation('wght', 400.0),
                      //           ],
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      // Gap(12),
                      // GestureDetector(
                      //   onTap: () async {
                      //     if (!authController.uploadDocuments.value) {
                      //       final date = await pickDate(context);
                      //       if (date != null) {
                      //         authController.documentValidityDate.value =
                      //             "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
                      //         authController.documentValidityDate.refresh();
                      //       }
                      //     }
                      //   },
                      //   child: Container(
                      //     width: double.infinity,
                      //     height: 56,
                      //     padding: EdgeInsets.only(
                      //         left: 12, right: 28, top: 16, bottom: 16),
                      //     decoration: ShapeDecoration(
                      //       color: Colors.white,
                      //       shape: RoundedRectangleBorder(
                      //         side: BorderSide(
                      //           width: 1,
                      //           color: const Color(0xFFDDDDDD),
                      //         ),
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //     ),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      //       children: [
                      //         Obx(
                      //           () => Text(
                      //             authController
                      //                     .documentValidityDate.value.isEmpty
                      //                 ? 'Document vaidity (DDMMYYYY)'
                      //                 : authController
                      //                     .documentValidityDate.value,
                      //             style: TextStyle(
                      //               color: const Color(0xFFAAAAAA),
                      //               fontSize: 16,
                      //               fontFamily: 'Open',
                      //               fontVariations: [
                      //                 FontVariation('wght', 400.0),
                      //               ],
                      //             ),
                      //           ),
                      //         ),
                      //         SvgPicture.asset(dateIcon),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      // Gap(12),
                      // GestureDetector(
                      //   onTap: () async {
                      //     if (authController.uploadDocuments.value) {
                      //     } else {
                      //       final value = await dialogImageOption(Get.context!);
                      //       authController.tvdeDriverLicense.value = value;
                      //       authController.tvdeDriverLicense.refresh();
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
                    } else if (authController.tvdeDriverLicense.value == null ||
                        authController.tvdeDriverLicense.value!.path.isEmpty) {
                      showSnackBar(Get.context!,
                          'Kindly upload front side of driving license'.tr);
                    } else if (authController.tvdeDriverLicenseBack.value ==
                            null ||
                        authController
                            .tvdeDriverLicenseBack.value!.path.isEmpty) {
                      showSnackBar(Get.context!,
                          'Kindly upload back side of driving license'.tr);
                    } else {
                      authController.uploadingDocuments.add('uploading');
                      await Future.wait([
                        authController.updateDocuments(
                          apiParameter: 'document',
                          pic: authController.tvdeDriverLicense.value,
                          payload: {
                            'document_type': 'DRIVING_LICENSE_FRONT',
                            'expiration_date': '2026-12-31',
                          },
                        ),
                        authController.updateDocuments(
                          apiParameter: 'document',
                          pic: authController.tvdeDriverLicenseBack.value,
                          payload: {
                            'document_type': 'DRIVING_LICENSE_BACK',
                            'expiration_date': '2026-12-31',
                          },
                        )
                      ]).then(
                        (value) {
                          final allSuccess = value.every((r) => r == true);
                          if (allSuccess) {
                            authController.tvdeDriverlicenseUploaded.value =
                                true;
                            authController.tvdeDriverNavigation([
                              MapEntry(
                                  authController
                                      .tvdeProofOfIdentityUploaded.value,
                                  () => Get.to(
                                      () => const TvdeProofOfIdentity())),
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
