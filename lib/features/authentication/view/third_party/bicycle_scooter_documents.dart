import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/documents_rejected_view.dart';
import 'package:bold_driver/features/authentication/view/documents_verification_inprogress_view.dart';
import 'package:bold_driver/features/authentication/view/profile_blocked_view.dart';
import 'package:bold_driver/features/authentication/view/profile_rejected_view.dart';
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'bicycle_scootor_account_details.dart';
import 'bicycle_scootor_proof_of_activity.dart';
import 'bicycle_scootor_proof_of_address.dart';
import 'bicycle_scootor_proof_of_identity.dart';

class BicycleScooterDocuments extends StatelessWidget {
  const BicycleScooterDocuments({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      appBar: const ScreensAppbar(title: ''),
      body: Padding(
        padding:
            const EdgeInsets.only(top: 24, left: 16, right: 16, bottom: 30),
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
                    const Gap(24),
                    const Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    const Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BicycleScootorProofOfIdentity());
                      },
                          'Proof of Identity',
                          authController
                              .bicycleScootorProofOfIdentityUploaded.value),
                    ),
                    const Gap(24),
                    const Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    const Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BicycleScootorProofOfAddress());
                      },
                          'Proof of Address',
                          authController
                              .bicycleScootorProofOfAddressUploaded.value),
                    ),
                    const Gap(24),
                    const Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    const Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BicycleScootorProofOfActivity());
                      },
                          'Proof of activity [Tax Registration]',
                          authController
                              .bicycleScootorProofOfActivityUploaded.value),
                    ),
                    const Gap(24),
                    const Divider(
                      color: Color.fromRGBO(221, 221, 221, 1),
                    ),
                    const Gap(24),
                    Obx(
                      () => rowItem(() {
                        Get.to(() => const BicycleScootorAccountDetails());
                      },
                          'Account Details',
                          authController
                              .bicycleScootorAccountDetailsUploaded.value),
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
                              .bicycleScootorProofOfIdentityUploaded.value ==
                          false ||
                      authController
                              .bicycleScootorProofOfAddressUploaded.value ==
                          false ||
                      authController
                              .bicycleScootorProofOfActivityUploaded.value ==
                          false ||
                      authController
                              .bicycleScootorAccountDetailsUploaded.value ==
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
                    : const Text(
                        'Continue',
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
          Flexible(
            child: Text(
              name.tr,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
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
                  : const SizedBox.shrink(),
              const Gap(8),
              const Icon(Icons.arrow_forward_ios_rounded),
            ],
          )
        ],
      ),
    );
  }
}
