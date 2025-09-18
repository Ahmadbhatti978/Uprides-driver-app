import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_certificate.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_driver_license.dart';
import 'package:bold_driver/features/authentication/view/tvde_documents/tvde_proof_of_identity.dart';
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

class TvdeCriminalRecord extends StatelessWidget {
  const TvdeCriminalRecord({super.key});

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
                        'Criminal Record'.tr,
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
                        'Make sure the uploaded Criminal Record should state "NADA CONSTA ACERCA DA PESSOA ACIMA IDENTIFICADA"'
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
                            authController.tvdeCriminalRecord.value = value;
                            print("authController.tvdeCriminalRecord.value: ${authController.tvdeCriminalRecord.value}");
                            authController.tvdeCriminalRecord.refresh();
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
                        () => authController.tvdeCriminalRecord.value != null
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Gap(32),
                                  authController.tvdeCriminalRecord.value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'pdf' ||
                                          authController.tvdeCriminalRecord
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'doc' ||
                                          authController.tvdeCriminalRecord
                                                  .value!.path
                                                  .split('.')
                                                  .last
                                                  .toLowerCase() ==
                                              'docx' ||
                                          authController.tvdeCriminalRecord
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
                                                              .tvdeCriminalRecord
                                                              .value!
                                                              .path
                                                              .split('.')
                                                              .last
                                                              .toLowerCase() ==
                                                          'pdf'
                                                      ? Image.asset(pdfImage)
                                                      : authController
                                                                      .tvdeCriminalRecord
                                                                      .value!
                                                                      .path
                                                                      .split(
                                                                          '.')
                                                                      .last
                                                                      .toLowerCase() ==
                                                                  'doc' ||
                                                              authController
                                                                      .tvdeCriminalRecord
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
                                                          .tvdeCriminalRecord
                                                          .value = null;
                                                      authController
                                                          .tvdeCriminalRecord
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
                                              authController.tvdeCriminalRecord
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
                                          clipBehavior: Clip.none,
                                          children: [
                                            Container(
                                              width: 64,
                                              height: 64,
                                              decoration: ShapeDecoration(
                                                image: DecorationImage(
                                                  image: FileImage(
                                                      authController
                                                          .tvdeCriminalRecord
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
                                                      .tvdeCriminalRecord
                                                      .value = null;
                                                  authController
                                                      .tvdeCriminalRecord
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
                    ],
                  ),
                ),
              ),
              Obx(
                () => FilledButton(
                  onPressed: () async {
                    if (authController.uploadDocuments.value) {
                    } else if (authController.tvdeCriminalRecord.value ==
                            null ||
                        authController.tvdeCriminalRecord.value!.path.isEmpty) {
                      showSnackBar(Get.context!, 'Kindly upload document'.tr);
                    } else {
                      await authController.updateDocuments(
                        apiParameter: 'document',
                        pic: authController.tvdeCriminalRecord.value,
                        payload: {
                          'document_type': 'CRIMINAL_RECORD',
                          'expiration_date': '2026-12-31',
                        },
                      ).then(
                        (value) {
                          if (value) {
                            authController.tvdeCriminalRecordUploaded.value =
                                true;
                            authController.tvdeDriverNavigation([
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
                              MapEntry(
                                  authController
                                      .tvdeProofOfIdentityUploaded.value,
                                  () => Get.to(
                                      () => const TvdeProofOfIdentity())),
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
