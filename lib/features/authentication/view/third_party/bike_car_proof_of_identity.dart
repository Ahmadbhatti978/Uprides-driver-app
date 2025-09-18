import 'package:bold_driver/features/authentication/view/third_party/bike_car_account_details.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_criminal_record.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_driver_license.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_mot_certificate.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_proof_of_activity.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_proof_of_address.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_vehicle_insurance.dart';
import 'package:bold_driver/features/authentication/view/third_party/bike_car_vehicle_registration.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';
import '../../../../util/colors.dart';
import '../../controller/authentication_controller.dart';

class BikeCarProofOfIdentity extends StatelessWidget {
  const BikeCarProofOfIdentity({super.key});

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
                      'Identification Document'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(8),
                    Text(
                      'Select the document type from the drop-down before uploading and continue.'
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
                    Gap(29),
                    Container(
                      height: 48,
                      width: double.infinity,
                      color: Color(0xFFEEEEEE),
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Obx(
                        () => DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            isExpanded: true,
                            dropdownColor: Colors.white,
                            value: authController
                                .selectedbikeCarProofOfIdentityAlternative
                                .value, // Selected item
                            items:
                                authController.bikeCarProofOfIdentityAlternative
                                    .map((item) => DropdownMenuItem<String>(
                                          value: item,
                                          child: Text(item),
                                        ))
                                    .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                authController
                                    .selectedbikeCarProofOfIdentityAlternative
                                    .value = value;
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                    Gap(48),
                    GestureDetector(
                      onTap: () async {
                        final value = await dialogImageOption(Get.context!);
                        authController.bikeCarProofOfIdentity.value = value;
                        authController.bikeCarProofOfIdentity.refresh();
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
                      () => authController.bikeCarProofOfIdentity.value != null
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Gap(32),
                                authController
                                            .bikeCarProofOfIdentity.value!.path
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
                                                        .bikeCarProofOfIdentity
                                                        .value = null;
                                                    authController
                                                        .bikeCarProofOfIdentity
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
                                                .bikeCarProofOfIdentity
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
                                                    .bikeCarProofOfIdentity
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
                                                    .bikeCarProofOfIdentity
                                                    .value = null;
                                                authController
                                                    .bikeCarProofOfIdentity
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
                  } else if (authController.bikeCarProofOfIdentity.value ==
                          null ||
                      authController
                          .bikeCarProofOfIdentity.value!.path.isEmpty) {
                    showSnackBar(Get.context!, 'Kindly upload document');
                  } else {
                    await authController.updateDocuments(
                      apiParameter: 'document',
                      pic: authController.bikeCarProofOfIdentity.value,
                      payload: {
                        'document_type': 'PROOF_OF_IDENTITY',
                        'expiration_date': '2026-12-31',
                      },
                    ).then(
                      (value) {
                        if (value) {
                          authController.bikeCarProofOfIdentityUploaded.value =
                              true;
                          authController.bikeCarNavigation([
                            MapEntry(
                              authController
                                  .bikeCarCriminalRecordUploaded.value,
                              () => Get.to(() => const BikeCarCriminalRecord()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarAccountDetailsUploaded.value,
                              () => Get.to(() => const BikeCarAccountDetails()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarDriversLicenseUploaded.value,
                              () => Get.to(() => const BikeCarDriverLicense()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarVehicleInsuranceUploaded.value,
                              () =>
                                  Get.to(() => const BikeCarVehicleInsurance()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarMOTCertificateUploaded.value,
                              () => Get.to(() => const BikeCarMotCertificate()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarProofOfActivityUploaded.value,
                              () =>
                                  Get.to(() => const BikeCarProofOfActivity()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarVehicleRegistrationUploaded.value,
                              () => Get.to(
                                  () => const BikeCarVehicleRegistration()),
                            ),
                            MapEntry(
                              authController
                                  .bikeCarProofOfAddressUploaded.value,
                              () => Get.to(() => const BikeCarProofOfAddress()),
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
