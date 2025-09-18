import 'dart:developer';

import 'package:bold_driver/features/authentication/view/email_phoneno.dart';
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import '../../../util/utils.dart';

class SigninOtp extends StatelessWidget {
  const SigninOtp({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
            vertical: kToolbarHeight - 15, horizontal: horizontalSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton.filledTonal(
                onPressed: () => Get.back(),

                //   style: IconButton.styleFrom(foregroundColor: Colors.black),
                icon: const Icon(Icons.arrow_back_ios_rounded)),
            const Gap(20),
            const Text("Enter the 4 digit code sent to your email",
                style: TextStyle(
                    fontSize: 20,
                    wordSpacing: -0.4,
                    letterSpacing: -0.1,
                    fontVariations: <FontVariation>[
                      FontVariation('wght', 520.0)
                    ])),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Directionality(
                // Specify direction if desired
                textDirection: TextDirection.ltr,
                child: Pinput(
                  length: 4,
                  //   controller: pinController,

                  validator: (value) {
                    return authController.validatorEmail.value
                        ? null
                        : 'Pin is incorrect';
                  },
                  hapticFeedbackType: HapticFeedbackType.lightImpact,
                  onCompleted: (pin) {
                    debugPrint('onCompleted: $pin');
                    authController.isEmailButtonClickable.value = true;
                  },
                  onChanged: (value) {
                    authController.validatorEmail.value = true;
                    authController.isEmailButtonClickable.value = false;
                    authController.emailPin.value = value;
                  },

                  cursor: Container(
                    color: Colors.grey,
                    width: 1.2,
                    height: Get.size.width * .08,
                  ),
                  defaultPinTheme: PinTheme(
                    width: Get.size.width * .25,
                    height: Get.size.width * .16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                          color: const Color.fromARGB(255, 221, 221, 221)),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    width: Get.size.width * .25,
                    height: Get.size.width * .16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black, width: 1.5),
                    ),
                  ),
                  submittedPinTheme: PinTheme(
                    width: Get.size.width * .22,
                    height: Get.size.width * .16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: const Color.fromARGB(255, 200, 200, 200)),
                    ),
                  ),
                  errorPinTheme: PinTheme(
                    width: Get.size.width * .22,
                    height: Get.size.width * .16,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.redAccent),
                    ),
                  ),
                ),
              ),
            ),
            Obx(
              () => authController.resendEmail.value
                  ? TextButton(
                      onPressed: () {
                        authController.startEmailTimer();
                        authController
                            .updateEmail(
                                authController.emailSigninController.text)
                            .then((v) {
                          if (v == true) {
                          } else {
                            authController.validator.value = false;
                            showGetxSnackBar('Error', 'Something went wrong');
                          }
                        });
                      },
                      child: const Text(
                        "Resent OTP",
                        style: TextStyle(
                            fontSize: 16,
                            textBaseline: TextBaseline.alphabetic,
                            decoration: TextDecoration.underline,
                            fontVariations: <FontVariation>[
                              FontVariation('wght', 460.0),
                            ],
                            decorationColor: Color.fromRGBO(24, 196, 184, 1),
                            color: Color.fromRGBO(24, 196, 184, 1)),
                      ),
                    )
                  : Text(
                      "You can request code again in ${authController.remainingEmailSeconds.value} s",
                      style: const TextStyle(
                          fontSize: 14,
                          fontVariations: <FontVariation>[
                            FontVariation('wght', 460.0),
                          ],
                          color: Color.fromRGBO(137, 137, 137, 1)),
                    ),
            ),
            const Gap(20),
            Obx(
              () => Opacity(
                opacity:
                    authController.isEmailButtonClickable.value ? 1.0 : 0.30,
                child: FilledButton(
                  onPressed: () async {
                    if (authController.isEmailButtonClickable.value) {
                      await authController
                          .updateEmailOtp(authController.emailPin.value)
                          .then((v) {
                        if (v == true) {
                          if (authController.isNew!.value == false) {
                            log('Already Registered');
                            authController.loginWithEmail().then(
                              (value) {
                                if (value) {
                                  Get.offAll(
                                      () => const HomeBottomNavigationView());
                                } else {
                                  showGetxSnackBar(
                                      'Error', 'Something went wrong');
                                }
                              },
                            );
                          } else {
                            Get.to(
                              () => const EmailPhoneNo(),
                            );
                          }
                        } else {
                          authController.validator.value = false;
                          showGetxSnackBar('Error', 'Something went wrong');
                        }
                      });
                    } else {}
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.black,
                    fixedSize: Size(Get.size.width, 56),
                  ),
                  child: authController.isEmailPinButton.value
                      ? const Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : const Text("Submit"),
                ),
              ),
            ),
            const Spacer(),
            const Text(
              'Lorem ipsum dolor sit amet consectetur. Eget venenatis est adipiscing senectus. Adipiscing lorem est scelerisque congue donec in. Morbi augue nisl consequat velit volutpat praesent enim nam. ',
              style: TextStyle(
                  fontFamily: 'Open',
                  fontSize: 14,
                  fontVariations: <FontVariation>[
                    FontVariation('wght', 420.0),
                  ],
                  color: Color.fromRGBO(119, 119, 119, 1)),
            ),
          ],
        ),
      ),
    );
  }
}
