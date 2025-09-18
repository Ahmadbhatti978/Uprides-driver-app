import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/new_getstarted_login.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PersonaSuccessView extends StatelessWidget {
  String? userStatus;
  PersonaSuccessView({super.key, this.userStatus = 'completed'});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 38.0),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: Get.height,
            ),
            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    userStatus == 'completed'
                        ? 'You have successfully uploaded your document'.tr
                        : 'Verification in progress'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 700.0),
                      ],
                    ),
                  ),
                  Gap(8),
                  userStatus == 'completed'
                      ? Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Your document has been '.tr,
                                style: TextStyle(
                                  color: const Color(0xFF777777),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                              TextSpan(
                                text: 'successfully verified.'.tr,
                                style: TextStyle(
                                  color: const Color(0xFF18C4B8),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 600.0),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        )
                      : Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    'We\'re currently reviewing your submission. If we need any additional information, we\'ll get in touch with you by email'
                                        .tr,
                                style: TextStyle(
                                  color: const Color(0xFF777777),
                                  fontSize: 14,
                                  fontFamily: 'Open',
                                  fontVariations: [
                                    FontVariation('wght', 400.0),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                  Gap(64),
                  Image.asset(personaSuccess),
                  Gap(46),
                  GestureDetector(
                    onTap: () {
                      if (authController.accessToken.isNotEmpty) {
                        authController.storageBox.remove('retryToken');
                        authController.startDriverInfoPolling();
                      } else {
                        authController.storageBox.remove('accessToken');
                        authController.storageBox.remove('refreshToken');
                        Get.offAll(() => NewGetStartedLogin());
                      }
                    },
                    child: Text(
                      authController.accessToken.isNotEmpty
                          ? 'Go to home'.tr
                          : 'Go to login'.tr,
                      style: TextStyle(
                        color: const Color(0xFF18C4B8),
                        fontSize: 20,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 500.0),
                        ],
                        decoration: TextDecoration.underline,
                        decorationColor: Color(0xFF18C4B8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
