import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/appbar/screens_appbar.dart';
import '../../../../util/image_assets.dart';
import 'bike_car_driver_license.dart';
import 'bike_car_mot_certificate.dart';
import 'bike_car_proof_of_activity.dart';
import 'bike_car_vehicle_insurance.dart';
import 'bike_car_vehicle_registration.dart';

class BikeCarBoldRequirements extends StatelessWidget {
  const BikeCarBoldRequirements({super.key});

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
                        Get.to(() => const BikeCarDriverLicense());
                      }, 'Driver’s Licence ',
                          authController.bikeCarDriversLicenseUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarVehicleInsurance());
                      }, 'Vehicle Insurance',
                          authController.bikeCarVehicleInsuranceUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarMotCertificate());
                      }, 'MOT Certificate',
                          authController.bikeCarMOTCertificateUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarProofOfActivity());
                      }, 'Proof of activity [Tax Registration]',
                          authController.bikeCarProofOfActivityUploaded.value),
                    ),
                    Gap(24),
                    Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BikeCarVehicleRegistration());
                      },
                          'Vehicle Registration Document',
                          authController
                              .bikeCarVehicleRegistrationUploaded.value),
                    ),
                  ],
                ),
              ),
            ),
            // FilledButton(
            //   onPressed: () {
            //     if (authController.bikeCarDriversLicenseUploaded.value == false ||
            //         authController.bikeCarVehicleInsuranceUploaded.value ==
            //             false ||
            //         authController.bikeCarMOTCertificateUploaded.value ==
            //             false ||
            //         authController.bikeCarProofOfActivityUploaded.value ==
            //             false ||
            //         authController.bikeCarVehicleRegistrationUploaded.value ==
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
          Flexible(
            child: Text(
              name.tr,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontFamily: 'Red Hat Display',
                fontVariations: [
                  FontVariation('wght', 600.0),
                ],
              ),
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
