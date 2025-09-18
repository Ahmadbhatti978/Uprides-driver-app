import 'dart:developer';

import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/controller/persona_controller.dart';
import 'package:bold_driver/features/authentication/view/new_getstarted_login.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class PersonaFailureView extends StatelessWidget {
  const PersonaFailureView({super.key});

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
                    'Verification Failed'.tr,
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
                    'We couldn’t verify your documents. Please review your details and try again.'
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
                  Image.asset(personaFailure),
                  Gap(46),
                  Builder(builder: (context) {
                    final retryToken =
                        authController.storageBox.read('retryToken');
                    return GestureDetector(
                      onTap: () async {
                        if (authController.uploadingDocuments.isNotEmpty) {
                          return;
                        } else {
                          if (authController.accessToken.value.isEmpty) {
                            log('retry token');
                            authController.accessToken.value = retryToken;
                            authController.accessToken.refresh();
                            authController.uploadingDocuments.add('retry');
                            await authController.getRetryPersonaLink();
                            log('verifcatuin link ${authController.verificationLinkForRetry.value}');
                            final personaController =
                                Get.put(PersonaController());
                            personaController.startOrResumeInquiry(
                                templateId: authController
                                    .verificationLinkForRetry.value);
                            authController.uploadingDocuments.clear();
                          } else {
                            log('access ya refresh token');
                            authController.uploadingDocuments.add('retry');
                            await authController.getRetryPersonaLink();
                            log('verifcatuin link ${authController.verificationLinkForRetry.value}');
                            final personaController =
                                Get.put(PersonaController());
                            personaController.startOrResumeInquiry(
                                templateId: authController
                                    .verificationLinkForRetry.value);
                            authController.uploadingDocuments.clear();
                          }
                        }
                      },
                      child: Obx(
                        () => authController.uploadingDocuments.isNotEmpty
                            ? CircularProgressIndicator(
                                color: Colorx.primary,
                              )
                            : Text(
                                ' Retry Verification'.tr,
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
                    );
                  }),

                  Gap(46),
                  GestureDetector(
                    onTap: () {
                      authController.storageBox.remove('accessToken');
                      authController.storageBox.remove('refreshToken');
                      Get.offAll(() => NewGetStartedLogin());
                    },
                    child: Text( 'Go to login'.tr,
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
