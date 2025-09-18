import 'dart:developer';
import 'package:bold_driver/features/home/view/bottomNavbar.dart';
import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'email.dart';

class OTP extends StatelessWidget {
  const OTP({
    super.key,
  });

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
                onPressed: () => Navigator.pop(context),

                //   style: IconButton.styleFrom(foregroundColor: Colors.black),
                icon: const Icon(Icons.arrow_back_ios_rounded)),
            const Gap(20),
            const Text("Enter the 6 digit code sent to your phone number",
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
                  length: 6,
                  //   controller: pinController,

                  validator: (value) {
                    return authController.validator.value
                        ? null
                        : 'Pin is incorrect';
                  },
                  hapticFeedbackType: HapticFeedbackType.lightImpact,
                  onCompleted: (pin) {
                    debugPrint('onCompleted: $pin');
                    // setState(() {
                    //   isClickable = true;
                    // });
                    authController.isClickable.value = true;
                  },
                  onChanged: (value) {
                    authController.validator.value = true;
                    authController.isClickable.value = false;
                    // setState(() {
                    //   isClickable = false;
                    // });
                    // setState(() => pin = value);
                    authController.pin.value = value;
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
              () => authController.resend.value
                  ? TextButton(
                      onPressed: () async {
                        authController.startTimer();
                        await authController
                            .updatePhoneNumber(
                                authController.pnumber.phoneNumber!)
                            .then((v) {
                          if (v == true) {
                          } else {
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
                      "You can request code again in ${authController.remainingSeconds.value} s",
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
                opacity: authController.isClickable.value ? 1.0 : 0.30,
                child: FilledButton(
                    onPressed: authController.isClickable.value
                        ? () async => await authController
                                .updatePhoneOtp(
                              authController.pin.value,
                            )
                                .then((v) {
                              if (v == true) {
                                if (authController.isNew!.value == false) {
                                  log('Already Registered');
                                  authController.loginWithOTP().then(
                                    (value) {
                                      if (value) {
                                        Get.offAll(() =>
                                            const HomeBottomNavigationView());
                                      } else {
                                        showGetxSnackBar(
                                            'Error', 'Something went wrong');
                                      }
                                    },
                                  );
                                } else {
                                  Get.to(
                                    () => const AfterSignUpEmailView(),
                                  );
                                }
                              } else {
                                authController.validator.value = false;
                                showGetxSnackBar(
                                    'Error', 'Something went wrong');
                              }
                            })
                        : null,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.black,
                      fixedSize: Size(Get.size.width, 56),
                    ),
                    child: const Text("Submit")),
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
