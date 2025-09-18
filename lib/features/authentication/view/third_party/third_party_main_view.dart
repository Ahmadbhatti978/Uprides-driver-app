import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../util/image_assets.dart';
import 'bicycle_scooter_documents.dart';
import 'bike_car_documents.dart';

class ThirdPartyMainView extends StatelessWidget {
  const ThirdPartyMainView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      appBar: ScreensAppbar(title: ''),
      body: Padding(
        padding: EdgeInsets.only(
          top: 24,
          left: 16,
          right: 16,
          bottom: 30,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Let’s Get Started'.tr,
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
              'Select your preferred delivery channel'.tr,
              style: TextStyle(
                color: Colors.black,
                fontSize: 13,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 400.0),
                ],
              ),
            ),
            Gap(45),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Obx(
                    () => boxContainer(() async {
                      authController.bikeCarDriversLicense.value = null;
                      authController.bikeCarDriversLicenseUploaded.value =
                          false;
                      authController.bikeCarVehicleInsurance.value = null;
                      authController.bikeCarVehicleInsuranceUploaded.value =
                          false;
                      authController.bikeCarMOTCertificate.value = null;
                      authController.bikeCarMOTCertificateUploaded.value =
                          false;
                      authController.bikeCarProofOfActivity.value = null;
                      authController.bikeCarProofOfActivityUploaded.value =
                          false;
                      authController.bikeCarVehicleRegistration.value = null;
                      authController.bikeCarVehicleRegistrationUploaded.value =
                          false;
                      authController.bikeCarProofOfAddress.value = null;
                      authController.bikeCarProofOfAddressUploaded.value =
                          false;
                      authController.bikeCarProofOfIdentity.value = null;
                      authController.bikeCarProofOfIdentityUploaded.value =
                          false;
                      authController.bikeCarCriminalRecord.value = null;
                      authController.bikeCarCriminalRecordUploaded.value =
                          false;
                      authController.bikeCarAccountDetails.value = null;
                      authController.bikeCarTaxNumber.clear();
                      authController.bikeCarIbanNumber.clear();
                      authController.bikeCarCheckbox.value = false;
                      authController.bikeCarAccountDetailsUploaded.value =
                          false;
                      authController.vehicleType.value = 'Bike';
                      await authController
                          .updateLicenseType(isThirdParty: true)
                          .then(
                        (value) {
                          if (value) {
                            Get.to(() => const BikeCarDocuments());
                          }
                        },
                      );
                    }, bike, 'Bike'.tr, authController.vehicleType.value),
                  ),
                ),
                Gap(20),
                Expanded(
                  child: Obx(
                    () => boxContainer(() async {
                      authController.bicycleScootorProofOfIdentity.value = null;
                      authController
                          .bicycleScootorProofOfIdentityUploaded.value = false;
                      authController.bicycleScootorProofOfAddress.value = null;
                      authController
                          .bicycleScootorProofOfAddressUploaded.value = false;
                      authController.bicycleScootorProofOfActivity.value = null;
                      authController
                          .bicycleScootorProofOfActivityUploaded.value = false;
                      authController.bicycleScootorTaxNumber.clear();
                      authController.bicycleScootorIbanNumber.clear();
                      authController.bicycleScootorCheckbox.value = false;
                      authController.bicycleScootorAccountDetails.value = null;
                      authController
                          .bicycleScootorAccountDetailsUploaded.value = false;
                      authController.vehicleType.value = 'Bicycle';
                      await authController
                          .updateLicenseType(isThirdParty: true)
                          .then(
                        (value) {
                          if (value) {
                            Get.to(() => const BicycleScooterDocuments());
                          }
                        },
                      );
                    }, bicycle, 'Bicycle'.tr, authController.vehicleType.value),
                  ),
                ),
              ],
            ),
            Gap(24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Obx(
                    () => boxContainer(() async {
                      authController.bicycleScootorProofOfIdentity.value = null;
                      authController
                          .bicycleScootorProofOfIdentityUploaded.value = false;
                      authController.bicycleScootorProofOfAddress.value = null;
                      authController
                          .bicycleScootorProofOfAddressUploaded.value = false;
                      authController.bicycleScootorProofOfActivity.value = null;
                      authController
                          .bicycleScootorProofOfActivityUploaded.value = false;
                      authController.bicycleScootorAccountDetails.value = null;
                      authController.bicycleScootorTaxNumber.clear();
                      authController.bicycleScootorIbanNumber.clear();
                      authController.bicycleScootorCheckbox.value = false;
                      authController
                          .bicycleScootorAccountDetailsUploaded.value = false;
                      authController.vehicleType.value = 'Scooter';
                      await authController
                          .updateLicenseType(isThirdParty: true)
                          .then(
                        (value) {
                          if (value) {
                            Get.to(() => const BicycleScooterDocuments());
                          }
                        },
                      );
                    }, scooter, 'Scooter'.tr, authController.vehicleType.value),
                  ),
                ),
                Gap(20),
                Expanded(
                  child: Obx(
                    () => boxContainer(() async {
                      authController.bikeCarDriversLicense.value = null;
                      authController.bikeCarDriversLicenseUploaded.value =
                          false;
                      authController.bikeCarVehicleInsurance.value = null;
                      authController.bikeCarVehicleInsuranceUploaded.value =
                          false;
                      authController.bikeCarMOTCertificate.value = null;
                      authController.bikeCarMOTCertificateUploaded.value =
                          false;
                      authController.bikeCarProofOfActivity.value = null;
                      authController.bikeCarProofOfActivityUploaded.value =
                          false;
                      authController.bikeCarVehicleRegistration.value = null;
                      authController.bikeCarVehicleRegistrationUploaded.value =
                          false;
                      authController.bikeCarProofOfAddress.value = null;
                      authController.bikeCarProofOfAddressUploaded.value =
                          false;
                      authController.bikeCarProofOfIdentity.value = null;
                      authController.bikeCarProofOfIdentityUploaded.value =
                          false;
                      authController.bikeCarCriminalRecord.value = null;
                      authController.bikeCarCriminalRecordUploaded.value =
                          false;
                      authController.bikeCarAccountDetails.value = null;
                      authController.bikeCarTaxNumber.clear();
                      authController.bikeCarIbanNumber.clear();
                      authController.bikeCarCheckbox.value = false;
                      authController.bikeCarAccountDetailsUploaded.value =
                          false;
                      authController.vehicleType.value = 'Car';
                      await authController
                          .updateLicenseType(isThirdParty: true)
                          .then(
                        (value) {
                          if (value) {
                            Get.to(() => const BikeCarDocuments());
                          }
                        },
                      );
                    }, carThird, 'Car'.tr, authController.vehicleType.value),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  GestureDetector boxContainer(
      void Function()? onTap, String imagePath, String title, String selected) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(
          top: 30,
          left: 40,
          right: 40,
          bottom: 30,
        ),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: title.toLowerCase() == selected.toLowerCase()
                ? BorderSide(width: 2, color: Color(0xFF18C4B8))
                : BorderSide(width: 1, color: Color(0xFFDDDDDD)),
            borderRadius: BorderRadius.circular(8),
          ),
          shadows: title.toLowerCase() == selected.toLowerCase()
              ? [
                  BoxShadow(
                    color: Color(0x14000000),
                    blurRadius: 33,
                    offset: Offset(4, 4),
                    spreadRadius: 0,
                  )
                ]
              : null,
        ),
        child: Column(
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: Image.asset(imagePath),
            ),
            Gap(10),
            Text(
              title,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontFamily: 'Open',
                fontVariations: [
                  FontVariation('wght', 400.0),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
