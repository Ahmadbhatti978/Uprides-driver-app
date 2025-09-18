import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/document/driver_certificate.dart';
import 'package:bold_driver/features/authentication/view/document/driver_license.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';

import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'criminal_record.dart';
import 'proof_identity.dart';

class DocumentsView extends StatelessWidget {
  const DocumentsView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ScreensAppbar(title: ''),
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
            vertical: kToolbarHeight - 35, horizontal: horizontalSpacing),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Select the document to upload and continue",
                        style: TextStyle(
                            fontSize: 20,
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 520.0)
                            ])),
                    const Gap(8),
                    const Text(
                      "Please upload all the required documents. Don’t worry your data will be safe and private.",
                      style: TextStyle(
                          fontSize: 14,
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 460.0),
                          ],
                          color: Color.fromRGBO(137, 137, 137, 1)),
                    ),
                    const Gap(8),
                    const Divider(
                      height: 48,
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        Get.to(() => const DriverCertificate());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'TVDE Driver Certificate ',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontVariations: <FontVariation>[
                                    FontVariation('wght', 620.0),
                                  ],
                                ),
                              ),
                              const Gap(8),
                              Obx(
                                () => authController
                                            .isTvdeDriverPicVerified!.value ==
                                        true
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: SvgPicture.asset(tick),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded)
                        ],
                      ),
                    ),
                    const Divider(
                      height: 48,
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        Get.to(() => const DriverLicense());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Driver’s License',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontVariations: <FontVariation>[
                                    FontVariation('wght', 620.0),
                                  ],
                                ),
                              ),
                              const Gap(8),
                              Obx(
                                () => authController.isDriversLicenseVerified!
                                                .value ==
                                            true &&
                                        authController
                                            .licenseNumber!.isNotEmpty &&
                                        authController
                                            .licenseExpiryDate!.isNotEmpty
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: SvgPicture.asset(tick),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded)
                        ],
                      ),
                    ),
                    const Divider(
                      height: 48,
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        Get.to(() => const ProofIdentity());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Proof of Identity',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontVariations: <FontVariation>[
                                    FontVariation('wght', 620.0),
                                  ],
                                ),
                              ),
                              const Gap(8),
                              Obx(
                                () => authController.isProofOfIdentityVerified!
                                                .value ==
                                            true &&
                                        authController
                                            .proofOfIdentityDocType!.isNotEmpty
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: SvgPicture.asset(tick),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded)
                        ],
                      ),
                    ),
                    const Divider(
                      height: 48,
                    ),
                    InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        Get.to(() => const CriminalRecord());
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Criminal Record',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 16,
                                  fontVariations: <FontVariation>[
                                    FontVariation('wght', 620.0),
                                  ],
                                ),
                              ),
                              const Gap(8),
                              Obx(
                                () => authController.isCriminalRecordVerified!
                                                .value ==
                                            true &&
                                        authController.criminalRecordExpiryDate!
                                            .isNotEmpty
                                    ? SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: SvgPicture.asset(tick),
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_forward_ios_rounded)
                        ],
                      ),
                    ),
                    const Divider(
                      height: 48,
                    ),
                    // const Spacer(),
                  ],
                ),
              ),
            ),
            Obx(
              () => FilledButton(
                  onPressed: () {
                    if (authController.isDriverRegisterButton.value) {
                    } else if (authController.isTvdeDriverPicVerified!.value ==
                            true &&
                        authController.isDriversLicenseVerified!.value ==
                            true &&
                        authController.isProofOfIdentityVerified!.value ==
                            true &&
                        authController.isCriminalRecordVerified!.value ==
                            true) {
                      authController.registerDriver().then((value) {
                        print('response value is $value');
                        if (value) {
                          Get.offAll(() => const HomeBottomNavigationView());
                        }
                      }).catchError((onError) {
                        print(onError.toString());
                      });
                    } else {}
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black,
                    fixedSize: Size(Get.size.width, 56),
                  ),
                  child: authController.isDriverRegisterButton.value == true
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text("Continue")),
            ),
          ],
        ),
      ),
    );
  }
}
