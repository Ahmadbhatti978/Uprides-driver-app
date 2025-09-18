import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/new_getstarted_login.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PersonaPermanentRejectView extends StatelessWidget {
  const PersonaPermanentRejectView({super.key});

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
                    'Too Many Attempts'.tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFFD20A0A),
                      fontSize: 24,
                      fontFamily: 'Red Hat Display',
                      fontVariations: [
                        FontVariation('wght', 700.0),
                      ],
                    ),
                  ),
                  Gap(8),
                  Text(
                    'You’ve tried for than 3 times. You can’t login now. Please contact to support team.'
                        .tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const Color(0xFF777777),
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400.0),
                      ],
                    ),
                  ),
                  Gap(84),
                  Image.asset(personaPermanentRejected),
                  Gap(46),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Need help? \nContact us at ',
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
                          text: 'support@uprides.eu',
                          style: TextStyle(
                            color: const Color(0xFF18C4B8),
                            fontSize: 16,
                            fontFamily: 'Open',
                            fontVariations: [
                              FontVariation('wght', 400.0),
                            ],
                            decoration: TextDecoration.underline,
                            decorationColor: const Color(0xFF18C4B8),
                          ),
                        ),
                      ],
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap(30),
                  GestureDetector(
                    onTap: () {
                      authController.storageBox.remove('accessToken');
                      authController.storageBox.remove('refreshToken');
                      authController.storageBox.remove('retryToken');
                      Get.offAll(() => NewGetStartedLogin());
                    },
                    child: Text(
                      'Go to login'.tr,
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
