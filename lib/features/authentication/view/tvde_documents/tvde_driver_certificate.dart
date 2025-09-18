import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_criminal_record.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_license.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_proof_of_identity.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/colors.dart';

class TvdeDriverCertificate extends StatelessWidget {
  const TvdeDriverCertificate({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.uploadDocuments.value,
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
                        'TVDE Driver Certificate'.tr,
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
                      Gap(32),
                      GestureDetector(
                        onTap: () async {
                          if (authController.uploadDocuments.value) {
                          } else {
                            final value = await dialogImageOption(Get.context!);
                            authController.tvdeDriverCertificate.value = value;
                            authController.tvdeDriverCertificate.refresh();
                          }
                        },
                        child: DottedBorder(
                          dashPattern: const [10, 2.5, 9, 3],
                          color: const Color(0xFFDDDDDD),
                          borderType: BorderType.RRect,
                          radius: const Radius.circular(12),
                          padding: const EdgeInsets.symmetric(vertical: 35),
                          child: SizedBox(
                            width: double.maxFinite,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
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
                      Obx(
                        () => authController.tvdeDriverCertificate.value != null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Gap(32),
                                  authController.tvdeDriverCertificate.value!
                                                  .path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'pdf' ||
                                          authController.tvdeDriverCertificate
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'doc' ||
                                          authController.tvdeDriverCertificate
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'docx' ||
                                          authController.tvdeDriverCertificate
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'txt'
                                      ? Column(
                                          children: [
                                            Stack(
                                              clipBehavior: Clip.none,
                                              children: [
                                                SizedBox(
                                                  width: 30,
                                                  height: 30,
                                                  child: authController
                                                              .tvdeDriverCertificate
                                                              .value!
                                                              .path
                                                              .split('.')
                                                              .last
                                                              .toLowerCase() ==
                                                          'pdf'
                                                      ? Image.asset(pdfImage)
                                                      : authController
                                                                      .tvdeDriverCertificate
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'doc' ||
                                                              authController
                                                                      .tvdeDriverCertificate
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
                                                  top: -10,
                                                  right: -10,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      authController
                                                          .tvdeDriverCertificate
                                                          .value = null;
                                                      authController
                                                          .tvdeDriverCertificate
                                                          .refresh();
                                                    },
                                                    child: Container(
                                                      decoration: ShapeDecoration(
                                                          color: Colors.black,
                                                          shape:
                                                              CircleBorder()),
                                                      padding:
                                                          EdgeInsets.all(3.0),
                                                      child: Icon(
                                                        Icons.close,
                                                        color: Colors.white,
                                                        size: 14,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Gap(12),
                                            Text(
                                              authController
                                                  .tvdeDriverCertificate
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
                                          clipBehavior: Clip.none,
                                          children: [
                                            Container(
                                              width: 64,
                                              height: 64,
                                              decoration: ShapeDecoration(
                                                image: DecorationImage(
                                                  image: FileImage(
                                                      authController
                                                          .tvdeDriverCertificate
                                                          .value!),
                                                  fit: BoxFit.fill,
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
                                              top: -6,
                                              right: -6,
                                              child: GestureDetector(
                                                onTap: () {
                                                  authController
                                                      .tvdeDriverCertificate
                                                      .value = null;
                                                  authController
                                                      .tvdeDriverCertificate
                                                      .refresh();
                                                },
                                                child: Container(
                                                  decoration: ShapeDecoration(
                                                      color: Colors.black,
                                                      shape: CircleBorder()),
                                                  padding: EdgeInsets.all(3.0),
                                                  child: Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                    size: 14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                ],
                              )
                            : SizedBox.shrink(),
                      ),
                      Gap(32),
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
                      //         value: authController
                      //             .selectedCertificate.value, // Selected item
                      //         items: authController.tvdeCertificateAlternative
                      //             .map((item) => DropdownMenuItem<String>(
                      //                   value: item,
                      //                   child: Text(item),
                      //                 ))
                      //             .toList(),
                      //         onChanged: (value) {
                      //           if (value != null) {
                      //             authController.selectedCertificate.value =
                      //                 value;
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
                      //       authController.tvdeDriverCertificate.value = value;
                      //       authController.tvdeDriverCertificate.refresh();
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
                    if (authController.uploadDocuments.value) {
                    } else if (authController.tvdeDriverCertificate.value ==
                            null ||
                        authController
                            .tvdeDriverCertificate.value!.path.isEmpty) {
                      showSnackBar(Get.context!, 'Kindly upload document'.tr);
                    } else {
                      await authController.updateDocuments(
                        apiParameter: 'document',
                        pic: authController.tvdeDriverCertificate.value,
                        payload: {
                          'document_type': 'TVDE_DRIVER_CERTIFICATE',
                          'expiration_date': '2026-12-31',
                        },
                      ).then(
                        (value) {
                          if (value) {
                            authController.tvdeDriverCertificateUploaded.value =
                                true;
                            authController.tvdeDriverNavigation([
                              MapEntry(
                                  authController
                                      .tvdeDriverlicenseUploaded.value,
                                  () =>
                                      Get.to(() => const TvdeDriverLicense())),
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
                            ]);
                          }
                        },
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 56),
                  ),
                  child: authController.uploadDocuments.value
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
