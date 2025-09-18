import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/documents_rejected_view.dart';
import 'package:bold_driver/features/authentication/view/documents_verification_inprogress_view.dart';
import 'package:bold_driver/features/authentication/view/profile_blocked_view.dart';
import 'package:bold_driver/features/authentication/view/profile_rejected_view.dart';
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/image_assets.dart';
import 'bike_car_account_details.dart';
import 'bike_car_bold_requirements.dart';
import 'bike_car_criminal_record.dart';
import 'bike_car_proof_of_address.dart';
import 'bike_car_proof_of_identity.dart';

class BikeCarDocuments extends StatelessWidget {
  const BikeCarDocuments({super.key});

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
                      'Select the document to upload and continue'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarBoldRequirements());
                      },
                          'BOLD Requirements',
                          (authController.bikeCarDriversLicenseUploaded.value &&
                              authController
                                  .bikeCarVehicleInsuranceUploaded.value &&
                              authController
                                  .bikeCarMOTCertificateUploaded.value &&
                              authController
                                  .bikeCarProofOfActivityUploaded.value &&
                              authController
                                  .bikeCarVehicleRegistrationUploaded.value)),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarProofOfAddress());
                      }, 'Proof of Address',
                          authController.bikeCarProofOfAddressUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarProofOfIdentity());
                      }, 'Proof of Identity',
                          authController.bikeCarProofOfIdentityUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarCriminalRecord());
                      }, 'Criminal Record',
                          authController.bikeCarCriminalRecordUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarAccountDetails());
                      }, 'Account Details',
                          authController.bikeCarAccountDetailsUploaded.value),
                    ),
                  ],
                ),
              ),
            ),
            Obx(
              () => FilledButton(
                onPressed: () async {
                  if (authController.completeRegistrationLoader.value) {
                  } else if (authController
                              .bikeCarDriversLicenseUploaded.value ==
                          false ||
                      authController.bikeCarVehicleInsuranceUploaded.value ==
                          false ||
                      authController.bikeCarMOTCertificateUploaded.value ==
                          false ||
                      authController.bikeCarProofOfActivityUploaded.value ==
                          false ||
                      authController.bikeCarVehicleRegistrationUploaded.value ==
                          false ||
                      authController.bikeCarProofOfAddressUploaded.value ==
                          false ||
                      authController.bikeCarProofOfIdentityUploaded.value ==
                          false ||
                      authController.bikeCarCriminalRecordUploaded.value ==
                          false ||
                      authController.bikeCarAccountDetailsUploaded.value ==
                          false) {
                    showSnackBar(Get.context!,
                        'Kindly upload all documents to complete registration');
                  } else {
                    await authController.completeRegistration().then(
                      (value) {
                        if (value) {
                          if (authController.newDriverModel.value.status!
                                  .toLowerCase() ==
                              'pending') {
                            if (authController.getDocuments.value.documents!
                                .any((element) =>
                                    element.status!.toLowerCase() ==
                                    'rejected')) {
                              Get.offAll(() => const DocumentsRejectedView());
                            } else {
                              Get.offAll(() =>
                                  const DocumentsVerificationInprogressView());
                            }
                          } else if (authController.newDriverModel.value.status!
                                  .toLowerCase() ==
                              'new-request') {
                            if (authController.getDocuments.value.documents!
                                .any((element) =>
                                    element.status!.toLowerCase() ==
                                    'rejected')) {
                              Get.offAll(() => const DocumentsRejectedView());
                            } else {
                              Get.offAll(() =>
                                  const DocumentsVerificationInprogressView());
                            }
                          } else if (authController.newDriverModel.value.status!
                                  .toLowerCase() ==
                              'rejected') {
                            Get.offAll(() => const ProfileRejectedView());
                          } else if (authController.newDriverModel.value.status!
                                  .toLowerCase() ==
                              'blocked') {
                            Get.offAll(() => const ProfileBlockedView());
                          } else {
                            Get.offAll(() => const HomeBottomNavigationView());
                          }
                        }
                      },
                    );
                  }
                },
                style: FilledButton.styleFrom(
                  fixedSize: Size(Get.width, 56),
                ),
                child: authController.completeRegistrationLoader.value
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

  InkWell rowItem(void Function()? onTap, String name, bool isVerified) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name.tr,
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontFamily: 'Red Hat Display',
              fontVariations: [
                FontVariation('wght', 600.0),
              ],
            ),
          ),
          Row(
            children: [
              isVerified
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: Image.asset(verifiedIcon),
                    )
                  : SizedBox.shrink(),
              Gap(8),
              Icon(Icons.arrow_forward_ios_rounded),
            ],
          )
        ],
      ),
    );
  }
}
