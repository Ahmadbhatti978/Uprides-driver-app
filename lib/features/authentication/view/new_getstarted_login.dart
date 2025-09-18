import 'dart:io';

import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../controller/authentication_controller.dart';
import 'new_signin.dart';
import 'new_signin_phone.dart';

class NewGetStartedLogin extends StatelessWidget {
  const NewGetStartedLogin({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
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
                  'Login to continue'.tr,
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
              Gap(16),
              Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Don’t have an account? '.tr,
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
                        text: 'Signup'.tr,
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            if (authController.appleLoader.value ||
                                authController.googleLoader.value) {
                            } else {
                              Get.back();
                            }
                            Get.back();
                          },
                        style: TextStyle(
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
              const Gap(40),
              buttonTile(() {
                Get.to(() => const NewSigninPhone());
              }, keypadImage, 'Login with Phone'.tr, false),
              const Gap(16),
              Obx(
                () => buttonTile(() async {
                  if (authController.googleLoader.value) {
                  } else {
                    await authController.loginWithGoogle();
                  }
                }, googleIcon, 'Login with Google'.tr,
                    authController.googleLoader.value),
              ),
              const Gap(16),
              buttonTile(() {
                Get.to(() => const NewSignin());
              }, emailIcon, 'Login with Email'.tr, false),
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
                          }, appleIcon, 'Login with Apple'.tr,
                              authController.appleLoader.value),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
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
