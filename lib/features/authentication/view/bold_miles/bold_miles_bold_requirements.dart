import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/image_assets.dart';
import '../../controller/authentication_controller.dart';
import 'bold_miles_mot_certificate.dart';
import 'bold_miles_proof_of_activity.dart';
import 'bold_miles_vehicle_insurance.dart';
import 'bold_miles_vehicle_registration.dart';
import 'bold_milles_driver_license.dart';

class BoldMilesBoldRequirements extends StatelessWidget {
  const BoldMilesBoldRequirements({super.key});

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
                        Get.to(() => const BoldMillesDriverLicense());
                      }, 'Driver’s Licence ',
                          authController.boldMilesDriversLicenseUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BoldMilesVehicleInsurance());
                      },
                          'Vehicle Insurance',
                          authController
                              .boldMilesVehicleInsuranceUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BoldMilesMotCertificate());
                      }, 'MOT Certificate',
                          authController.boldMilesMOTCertificateUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BoldMilesVehicleRegistration());
                      },
                          'Vehicle Registration Document',
                          authController
                              .boldMilesVehicleRegistrationUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BoldMilesProofOfActivity());
                      },
                          'Proof of Activity',
                          authController
                              .boldMilesProofOfActivityUploaded.value),
                    ),
                  ],
                ),
              ),
            ),
            // FilledButton(
            //   onPressed: () {
            //     if (authController.boldMilesDriversLicenseUploaded.value == false ||
            //         authController.boldMilesVehicleInsuranceUploaded.value ==
            //             false ||
            //         authController.boldMilesMOTCertificateUploaded.value ==
            //             false ||
            //         authController.boldMilesVehicleRegistrationUploaded.value ==
            //             false ||
            //         authController.boldMilesProofOfActivityUploaded.value ==
            //             false) {
            //       showSnackBar(Get.context!, 'Kindly upload all documents');
            //     } else {
            //       Get.back();
            //     }
            //   },
            //   style: FilledButton.styleFrom(
            //     fixedSize: Size(Get.width, 56),
            //   ),
            //   child: Text(
            //     'Continue',
            //     style: TextStyle(
            //       color: Colors.white,
            //       fontSize: 16,
            //       fontFamily: 'Red Hat Display',
            //       fontVariations: [
            //         FontVariation('wght', 700.0),
            //       ],
            //     ),
            //   ),
            // ),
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
