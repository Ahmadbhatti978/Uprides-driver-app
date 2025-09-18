import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_miles_mot_certificate.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_miles_proof_of_activity.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_miles_proof_of_address.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_miles_proof_of_identity.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_miles_vehicle_insurance.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_miles_vehicle_registration.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_milles_criminal_record.dart';
import 'package:bold_driver/features/authentication/view/bold_miles/bold_milles_driver_license.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';
import '../../../../util/colors.dart';

class BoldMilesAccountDetails extends StatelessWidget {
  const BoldMilesAccountDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      appBar: ScreensAppbar(title: ''),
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
                      'Account Details'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(8),
                    Text(
                      'Upload the original copy of bank stamped statement. '.tr,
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
                        final value = await dialogImageOption(Get.context!);
                        authController.boldMilesAccountDetails.value = value;
                        authController.boldMilesAccountDetails.refresh();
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
                      () => authController.boldMilesAccountDetails.value != null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Gap(32),
                                authController
                                            .boldMilesAccountDetails.value!.path
                                            .split('.')
                                            .last
                                            .toLowerCase() ==
                                        'pdf'
                                    ? Column(
                                        children: [
                                          Stack(
                                            clipBehavior: Clip.none,
                                            children: [
                                              SizedBox(
                                                width: 30,
                                                height: 30,
                                                child: Image.asset(pdfImage),
                                              ),
                                              Positioned(
                                                top: -10,
                                                right: -10,
                                                child: GestureDetector(
                                                  onTap: () {
                                                    authController
                                                        .boldMilesAccountDetails
                                                        .value = null;
                                                    authController
                                                        .boldMilesAccountDetails
                                                        .refresh();
                                                  },
                                                  child: Container(
                                                    decoration: ShapeDecoration(
                                                        color: Colors.black,
                                                        shape: CircleBorder()),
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
                                                .boldMilesAccountDetails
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
                                                image: FileImage(authController
                                                    .boldMilesAccountDetails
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
                                                    .boldMilesAccountDetails
                                                    .value = null;
                                                authController
                                                    .boldMilesAccountDetails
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
                    Text(
                      'NIF/Tax number'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    Gap(8),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      controller: authController.boldMilesTaxNumber,
                      decoration: InputDecoration(
                        // fillColor: const Color.fromRGBO(243, 243, 243, 1),
                        // filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        hintText: 'NIF/Tax number'.tr,
                        hintStyle: const TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                    Gap(8),
                    Text(
                      'Add 9 digits number'.tr,
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 12,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                    Gap(17),
                    Text(
                      'IBAN'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    Gap(8),
                    TextFormField(
                      keyboardType: TextInputType.number,
                      controller: authController.boldMilesIbanNumber,
                      decoration: InputDecoration(
                        // fillColor: const Color.fromRGBO(243, 243, 243, 1),
                        // filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide(
                              width: 1,
                              color:
                                  Color(0xFFDDDDDD)), // Remove the border side
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        hintText: 'PT50001465350642943257',
                        hintStyle: const TextStyle(
                          color: Color(0xFF777777),
                          fontSize: 16,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                    ),
                    Gap(42),
                    Row(
                      children: [
                        Obx(
                          () => SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              activeColor: Colorx.primary,
                              value: authController.boldMilesCheckbox.value,
                              onChanged: (value) {
                                authController.boldMilesCheckbox.value =
                                    !authController.boldMilesCheckbox.value;
                              },
                            ),
                          ),
                        ),
                        Gap(8),
                        Flexible(
                          child: SizedBox(
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text:
                                        'Your current address is same as of the submitted address proof. '
                                            .tr,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 14,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 400.0),
                                      ],
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Go to Proof of Address'.tr,
                                    style: TextStyle(
                                      color: Color(0xFF0B0BD2),
                                      fontSize: 14,
                                      fontFamily: 'Red Hat Display',
                                      fontVariations: [
                                        FontVariation('wght', 400.0),
                                      ],
                                      decoration: TextDecoration.underline,
                                      decorationColor: Color(0xFF0B0BD2),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Gap(30),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Obx(
              () => FilledButton(
                onPressed: () async {
                  if (authController.boldMilesAccountDetails.value == null ||
                      authController.boldMilesTaxNumber.text.isEmpty ||
                      authController.boldMilesIbanNumber.text.isEmpty) {
                    showSnackBar(Get.context!, 'Kindly fill all fields');
                  } else {
                    await authController.updateAccountDocuments(
                      apiParameter: 'document',
                      pic: authController.boldMilesAccountDetails.value,
                      payload: {
                        'tax_number': authController.boldMilesTaxNumber.text,
                        'iban_number': authController.boldMilesIbanNumber.text,
                      },
                    ).then(
                      (value) {
                        if (value) {
                          authController.boldMilesAccountDetailsUploaded.value =
                              true;
                          authController.boldMilesNavigation([
                            MapEntry(
                              authController
                                  .boldMilesDriversLicenseUploaded.value,
                              () =>
                                  Get.to(() => const BoldMillesDriverLicense()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesVehicleInsuranceUploaded.value,
                              () => Get.to(
                                  () => const BoldMilesVehicleInsurance()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesMOTCertificateUploaded.value,
                              () =>
                                  Get.to(() => const BoldMilesMotCertificate()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesVehicleRegistrationUploaded.value,
                              () => Get.to(
                                  () => const BoldMilesVehicleRegistration()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesProofOfActivityUploaded.value,
                              () => Get.to(
                                  () => const BoldMilesProofOfActivity()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesProofOfAddressUploaded.value,
                              () =>
                                  Get.to(() => const BoldMilesProofOfAddress()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesProofOfIdentityUploaded.value,
                              () => Get.to(
                                  () => const BoldMilesProofOfIdentity()),
                            ),
                            MapEntry(
                              authController
                                  .boldMilesCriminalRecordUploaded.value,
                              () => Get.to(
                                  () => const BoldMillesCriminalRecord()),
                            ),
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
    );
  }
}
