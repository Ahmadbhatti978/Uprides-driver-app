import 'dart:io';

import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/new_signup.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../splash/controller/splash_controller.dart';
import 'new_getstarted_login.dart';

class NewGetstarted extends StatelessWidget {
  const NewGetstarted({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();

    WidgetsBinding.instance.addPostFrameCallback((Duration timeStamp) async {
      // your code here
      authController.currentPosition.value = await getLastStoredLocation();
      authController.currentPosition.refresh();
    });
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: (Get.context?.mediaQueryPadding.top ?? 0) + kToolbarHeight,
            left: 16.0,
            right: 16.0,
            bottom: 30.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: SizedBox(
                  width: double.infinity,
                  height: Get.height * 0.25,
                  child: Image(
                    image: AssetImage(getStartedLogin),
                  ),
                ),
              ),
              const Gap(34),
              Center(
                child: Text(
                  'Sign up to continue'.tr,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
              ),
              const Gap(50),
              Obx(
                () => buttonTile(() async {
                  if (authController.googleLoader.value) {
                  } else {
                    await authController.loginWithGoogle();
                  }
                }, googleIcon, 'Signup with Google'.tr,
                    authController.googleLoader.value),
              ),
              Platform.isIOS
                  ? Column(
                      children: [
                        const Gap(16),
                        Obx(
                          () => buttonTile(() async {
                            if (authController.appleLoader.value) {
                            } else {
                              await authController.loginWithApple();
                            }
                          }, appleIcon, 'Signup with Apple'.tr,
                              authController.appleLoader.value),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
              const Gap(16),
              buttonTile(() {
                if (!Get.isRegistered<SplashController>()) {
                  final splashController = Get.put(SplashController());
                  final langMap = splashController.box.read('lang');

                  String languageCode = 'en';
                  String countryCode = 'US';

                  if (langMap is Map) {
                    languageCode = langMap['languageCode'] ?? 'en';
                    countryCode = langMap['countryCode'] ?? 'US';
                  }

                  splashController.languageSelect.value =
                      Locale(languageCode, countryCode);
                  splashController.languageSelect.refresh();
                }
                Get.to(() => const NewSignup());
              }, emailIcon, 'Signup with Email'.tr, false),
              const Gap(35),
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Already have an account? '.tr,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontFamily: 'Open',
                          fontVariations: [
                            FontVariation('wght', 400.0),
                          ],
                        ),
                      ),
                      TextSpan(
                        text: 'Login here'.tr,
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            if (authController.googleLoader.value ||
                                authController.appleLoader.value) {
                            } else {
                              if (!(Get.isRegistered<
                                  AuthenticationController>())) {
                                final authController =
                                    Get.put(AuthenticationController());
                              }
                              Get.to(() => const NewGetStartedLogin());
                            }
                          },
                        style: const TextStyle(
                          color: Color(0xFF18C4B8),
                          fontSize: 14,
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
              // const Gap(20),
            ],
          ),
        ),
      ),
    );
  }

  GestureDetector buttonTile(
      void Function()? onTap, String imagePath, String text, bool loader) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(
          top: Get.height * 0.018,
          left: 32,
          right: 32,
          bottom: Get.height * 0.018,
        ),
        decoration: ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            side: const BorderSide(width: 1, color: Color(0xFFDDDDDD)),
            borderRadius: BorderRadius.circular(99),
          ),
          shadows: [
            const BoxShadow(
              color: Color(0x0F000000),
              blurRadius: 33,
              offset: Offset(4, 4),
              spreadRadius: 0,
            )
          ],
        ),
        child: loader
            ? Center(
                child: CircularProgressIndicator(
                  color: Colorx.primary,
                ),
              )
            : Row(
                children: [
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: Image.asset(imagePath),
                  ),
                  const Gap(12),
                  Expanded(
                    child: Text(
                      text,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 24,
                        fontFamily: 'Red Hat Display',
                        fontVariations: [
                          FontVariation('wght', 600.0),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
