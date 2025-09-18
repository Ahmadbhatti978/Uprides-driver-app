import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/privacy_policy_view.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../../../util/image_assets.dart';
import 'tvde_bold_requirements.dart';
import 'tvde_criminal_record.dart';
import 'tvde_proof_of_identity.dart';

class TvdeMainView extends StatelessWidget {
  const TvdeMainView({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.completeRegistrationLoader.value,
          showLogoutDialog: !(Get.key.currentState?.canPop() ?? false),
        ),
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
                        'Select the document to upload '.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontFamily: 'Red Hat Display',
                          fontVariations: [
                            FontVariation('wght', 700.0),
                          ],
                        ),
                      ),
                      const Gap(32),
                      Obx(
                        () => rowItem(() {
                          if (authController
                                  .tvdeDriverCertificateUploaded.value &&
                              authController.tvdeDriverlicenseUploaded.value) {
                          } else {
                            Get.to(() => const TvdeBoldRequirements());
                          }
                        },
                            'Uprides Requirements',
                            (authController
                                    .tvdeDriverCertificateUploaded.value &&
                                authController.tvdeDriverlicenseUploaded.value),
                            !(authController
                                    .tvdeDriverCertificateUploaded.value &&
                                authController
                                    .tvdeDriverlicenseUploaded.value)),
                      ),
                      const Gap(24),
                      const Divider(
                        color: Color.fromRGBO(221, 221, 221, 1),
                      ),
                      const Gap(24),
                      Obx(
                        () => rowItem(() {
                          if (authController
                              .tvdeProofOfIdentityUploaded.value) {
                          } else {
                            Get.to(() => const TvdeProofOfIdentity());
                          }
                        },
                            'Proof of Identity',
                            authController.tvdeProofOfIdentityUploaded.value,
                            !authController.tvdeProofOfIdentityUploaded.value),
                      ),
                      const Gap(24),
                      const Divider(
                        color: Color.fromRGBO(221, 221, 221, 1),
                      ),
                      const Gap(24),
                      Obx(
                        () => rowItem(() {
                          if (authController.tvdeCriminalRecordUploaded.value) {
                          } else {
                            Get.to(() => const TvdeCriminalRecord());
                          }
                        },
                            'Criminal Record',
                            authController.tvdeCriminalRecordUploaded.value,
                            !authController.tvdeCriminalRecordUploaded.value),
                      ),
                      const Gap(24),
                      const Divider(
                        color: Color.fromRGBO(221, 221, 221, 1),
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                children: [
                  Row(
                    children: [
                      Obx(
                        () => Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Color(0xFF18C4B8), // Green border
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Checkbox(
                            value: authController.isCheckBoxChecked.value,
                            onChanged: (value) {
                              if (authController
                                  .completeRegistrationLoader.value) {
                              } else {
                                authController.isCheckBoxChecked.value =
                                    value ?? false;
                              }
                            },
                            activeColor: Colors.white,
                            checkColor: Color(0xFF18C4B8),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            side: BorderSide.none,
                            splashRadius: 0,
                          ),
                        ),
                      ),
                      Gap(8),
                      Flexible(
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'I agree to the '.tr,
                                style: TextStyle(
                                  color: const Color(0xFF777777),
                                  fontSize: 18,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              TextSpan(
                                  text: 'Terms'.tr,
                                  style: TextStyle(
                                    color: const Color(0xFF18C4B8),
                                    fontSize: 18,
                                    fontFamily: 'Open',
                                    fontVariations: [
                                      FontVariation('wght', 400.0),
                                    ],
                                    decoration: TextDecoration.underline,
                                    decorationColor: const Color(0xFF18C4B8),
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Get.to(() => PrivacyPolicyView(
                                            url:
                                                'https://www.uprides.eu/termsandcondition',
                                            title: 'Terms & Conditions',
                                          ));
                                    }),
                              TextSpan(
                                text: ' and '.tr,
                                style: TextStyle(
                                  color: const Color(0xFF777777),
                                  fontSize: 18,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: 'Privacy Policy.'.tr,
                                style: TextStyle(
                                  color: const Color(0xFF18C4B8),
                                  fontSize: 18,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                  decoration: TextDecoration.underline,
                                  decorationColor: const Color(0xFF18C4B8),
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Get.to(() => PrivacyPolicyView(
                                          url: 'https://www.uprides.eu/privacy',
                                          title: 'Privacy Policy',
                                        ));
                                  },
                              ),
                              TextSpan(
                                text: ' ',
                                style: TextStyle(
                                  color: const Color(0xFF777777),
                                  fontSize: 18,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(40),
                  Obx(
                    () => FilledButton(
                      onPressed: authController
                                  .completeRegistrationLoader.value ||
                              authController.registrationStep.value.isNotEmpty
                          ? null
                          : () async {
                              // Prevent double-clicking by checking if already processing
                              if (authController
                                  .registrationStep.value.isNotEmpty) {
                                return;
                              }

                              if (!authController
                                      .tvdeDriverCertificateUploaded.value ||
                                  !authController
                                      .tvdeDriverlicenseUploaded.value ||
                                  !authController
                                      .tvdeProofOfIdentityUploaded.value ||
                                  !authController
                                      .tvdeCriminalRecordUploaded.value) {
                                showSnackBar(
                                  Get.context!,
                                  'Kindly upload all documents to complete registration'
                                      .tr,
                                );
                                return;
                              }

                              if (!authController.isCheckBoxChecked.value) {
                                showSnackBar(
                                  Get.context!,
                                  'Kindly agree to Terms and Privacy Policy'.tr,
                                );
                                return;
                              }

                              authController.registrationStep.value =
                                  'submitting';

                              final success =
                                  await authController.completeRegistration();

                              if (success) {
                                authController.registrationStep.value =
                                    'polling';

                                // Start polling and wait for it to initialize
                                await authController.startDriverInfoPolling();

                                // Remove all storage data here
                                authController.storageBox
                                    .remove('onCameraScreen');
                                authController.storageBox
                                    .remove('imageUploaded');
                                authController.storageBox
                                    .remove('TVDE_DRIVER_CERTIFICATE');
                                authController.storageBox
                                    .remove('DRIVING_LICENSE_FRONT');
                                authController.storageBox
                                    .remove('DRIVING_LICENSE_BACK');
                                authController.storageBox
                                    .remove('PROOF_OF_IDENTITY_FRONT');
                                authController.storageBox
                                    .remove('PROOF_OF_IDENTITY_BACK');
                                authController.storageBox
                                    .remove('CRIMINAL_RECORD');
                                authController.storageBox.remove('authToken');

                                // Reset registration step after polling is started
                                authController.registrationStep.value = '';
                              } else {
                                authController.registrationStep.value = '';
                              }
                            },
                      style: FilledButton.styleFrom(
                        fixedSize: Size(Get.width, 56),
                      ),
                      child: authController.completeRegistrationLoader.value ||
                              authController.registrationStep.value.isNotEmpty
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
            ],
          ),
        ),
      ),
    );
  }

  InkWell rowItem(
      void Function()? onTap, String name, bool isVerified, bool showArrow) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name.tr,
            style: const TextStyle(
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
                  : const SizedBox.shrink(),
              showArrow ? const Gap(8) : SizedBox.shrink(),
              showArrow
                  ? const Icon(Icons.arrow_forward_ios_rounded)
                  : SizedBox.shrink(),
            ],
          )
        ],
      ),
    );
  }
}
