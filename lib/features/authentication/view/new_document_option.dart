import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'bold_miles/bold_miles_main_view.dart';
import 'third_party/third_party_main_view.dart';
import 'tvde_documents/tvde_main_view.dart';

class NewDocumentOption extends StatelessWidget {
  const NewDocumentOption({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      appBar: ScreensAppbar(title: ''),
      body: Padding(
        padding: EdgeInsets.only(
          top: 26,
          left: 16,
          right: 16,
          bottom: 30,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Select the below options'.tr,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                      ),
                    ),
                    Gap(32),
                    Obx(
                      () => customRadio(
                        () {
                          authController.driverType.value = 'TVDE Driver';
                        },
                        authController.driverType.value,
                        'TVDE Driver',
                      ),
                    ),
                    Gap(48),
                    Obx(
                      () => customRadio(
                        () {
                          authController.driverType.value =
                              '3rd party delivery partner';
                        },
                        authController.driverType.value,
                        '3rd party delivery partner',
                      ),
                    ),
                    Gap(48),
                    Obx(
                      () => customRadio(
                        () {
                          authController.driverType.value =
                              'Join as Bold miles Driver';
                        },
                        authController.driverType.value,
                        'Join as Bold miles Driver',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Obx(
              () => FilledButton(
                onPressed: () async {
                  if (authController.driverType.value ==
                      '3rd party delivery partner') {
                    authController.vehicleType.value = '';
                    Get.to(() => const ThirdPartyMainView());
                  } else if (authController.driverType.value == 'TVDE Driver') {
                    await authController
                        .updateLicenseType(isThirdParty: false)
                        .then(
                      (value) {
                        if (value) {
                          authController.tvdeDriverCertificate.value = null;
                          authController.tvdeDriverCertificateUploaded.value =
                              false;
                          authController.tvdeDriverLicense.value = null;
                          authController.tvdeDriverlicenseUploaded.value =
                              false;
                          authController.tvdeProofOfIdentity.value = null;
                          authController.tvdeProofOfIdentityUploaded.value =
                              false;
                          authController.tvdeCriminalRecord.value = null;
                          authController.tvdeCriminalRecordUploaded.value =
                              false;
                          Get.to(() => const TvdeMainView());
                        }
                      },
                    );
                  } else {
                    await authController
                        .updateLicenseType(isThirdParty: false)
                        .then((value) {
                      if (value) {
                        authController.boldMilesDriversLicense.value = null;
                        authController.boldMilesDriversLicenseUploaded.value =
                            false;
                        authController.boldMilesVehicleInsurance.value = null;
                        authController.boldMilesVehicleInsuranceUploaded.value =
                            false;
                        authController.boldMilesMOTCertificate.value = null;
                        authController.boldMilesMOTCertificateUploaded.value =
                            false;
                        authController.boldMilesProofOfActivity.value = null;
                        authController.boldMilesProofOfActivityUploaded.value =
                            false;
                        authController.boldMilesVehicleRegistration.value =
                            null;
                        authController
                            .boldMilesVehicleRegistrationUploaded.value = false;
                        authController.boldMilesProofOfAddress.value = null;
                        authController.boldMilesProofOfAddressUploaded.value =
                            false;
                        authController.boldMilesProofOfIdentity.value = null;
                        authController.boldMilesProofOfIdentityUploaded.value =
                            false;
                        authController.boldMilesCriminalRecord.value = null;
                        authController.boldMilesCriminalRecordUploaded.value =
                            false;
                        authController.boldMilesAccountDetails.value = null;
                        authController.boldMilesTaxNumber.clear();
                        authController.boldMilesIbanNumber.clear();
                        authController.boldMilesCheckbox.value = false;
                        authController.boldMilesAccountDetailsUploaded.value =
                            false;
                        Get.to(() => const BoldMilesMainView());
                      }
                    });
                  }
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Color.fromRGBO(24, 196, 184, 1),
                  fixedSize: Size(Get.width, 56),
                ),
                child: authController.uploadLicenseType.value
                    ? Center(
                        child: CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Continue'.tr,
                        textAlign: TextAlign.center,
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

  GestureDetector customRadio(
      void Function()? onTap, String selected, String title) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 24,
        child: Row(
          children: [
            Container(
              height: 24,
              width: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: title == selected
                    ? Color.fromRGBO(24, 196, 184, 1)
                    : Color.fromRGBO(119, 119, 119, 1),
                shape: BoxShape.circle,
              ),
              child: Container(
                height: 20,
                width: 20,
                decoration: BoxDecoration(
                  color: selected == title
                      ? Color.fromRGBO(24, 196, 184, 1)
                      : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
              ),
            ),
            Gap(16),
            Text(
              title.tr,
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
