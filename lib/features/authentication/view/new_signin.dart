import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/features/authentication/view/new_forgotpassword.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class NewSignin extends StatelessWidget {
  const NewSignin({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    WidgetsBinding.instance.addPostFrameCallback((Duration timeStamp) async {
      // your code here
      authController.currentPosition.value = await getLastStoredLocation();
      authController.currentPosition.refresh();
    });
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.loginLoader.value,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 24,
              right: 16,
              left: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello! Welcome back'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
                const Gap(8),
                Text(
                  'Login to continue'.tr,
                  style: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 20,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
                const Gap(24),
                Obx(
                  () => TextFormField(
                    enabled: !authController.loginLoader.value,
                    controller: authController.loginEmailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      fillColor: const Color.fromRGBO(243, 243, 243, 1),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 17),
                      hintText: 'Enter email address'.tr,
                      hintStyle: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Obx(
                  () => TextFormField(
                    enabled: !authController.loginLoader.value,
                    controller: authController.loginEmailPasswordController,
                    obscureText: authController.loginEmailPassword.value,
                    decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            authController.loginEmailPassword.value =
                                !authController.loginEmailPassword.value;
                          },
                          child: authController.loginEmailPassword.value == true
                              ? const Icon(
                                  Icons.remove_red_eye,
                                  size: 24,
                                  color: Color.fromRGBO(119, 119, 119, 1),
                                )
                              : SizedBox(
                                  width: 12,
                                  height: 12,
                                  child: Image.asset(
                                    closeEye,
                                  ),
                                ),
                        ),
                      ),
                      fillColor: const Color.fromRGBO(243, 243, 243, 1),
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none, // Remove the border side
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 17),
                      hintText: 'Enter password'.tr,
                      hintStyle: const TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 16,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
                      ),
                    ),
                  ),
                ),
                const Gap(8),
                GestureDetector(
                  onTap: () {
                    if (authController.loginLoader.value) {
                    } else {
                      authController.fromPhoneLoginPage.value = false;
                      authController.forgotPasswordController.clear();
                      Get.to(() => const NewForgotpassword());
                    }
                  },
                  child: Text(
                    'Forgot password?'.tr,
                    style: TextStyle(
                      color: Color(0xFF18C4B8),
                      fontSize: 14,
                      fontFamily: 'Open',
                      fontVariations: [
                        FontVariation('wght', 400.0),
                      ],
                      decoration: TextDecoration.underline,
                      decorationColor: Color(0xFF18C4B8),
                    ),
                  ),
                ),
                const Gap(32),
                Obx(
                  () => FilledButton(
                    onPressed: () async {
                      if (authController.loginLoader.value) {
                      } else if (authController
                          .loginEmailController.text.isEmpty) {
                        showSnackBar(Get.context!, 'Please enter email');
                      } else if (authController
                          .loginEmailPasswordController.text.isEmpty) {
                        showSnackBar(Get.context!, 'Please enter password');
                      } else if (!authController.validateEmail(
                          authController.loginEmailController.text)) {
                        showSnackBar(
                            Get.context!, 'Please enter a valid email');
                      } else {
                        await authController.loginSendEmail().then(
                          (value) {
                            if (value) {
                              PinDialog.show(
                                showTimer: true,
                                resendTap: () async {
                                  await authController.loginSendEmail().then(
                                    (value) {
                                      if (value) {
                                        showSnackBar(Get.context!, 'Otp send');
                                      }
                                    },
                                  );
                                },
                                isEmail: true,
                                title: authController.loginEmailController.text,
                                onConfirm: (otp) async {
                                  if (otp.isEmpty ||
                                      !RegExp(r'^[0-9]+$').hasMatch(otp)) {
                                    print("Invalid input: $otp");
                                    showSnackBar(Get.context!,
                                        'Please enter only numeric values.');
                                    return false; // Return false if OTP is invalid
                                  }

                                  print("Valid input: $otp");

                                  bool isVerified =
                                      await authController.loginVerifyEmail(
                                    otp: otp,
                                    token: authController.loginEmailToken.value,
                                  );

                                  if (isVerified) {
                                    Get.back(closeOverlays: true);
                                    authController.loginEmailController.clear();
                                    authController.loginEmailPasswordController
                                        .clear();
                                    authController.loginEmailPassword.value =
                                        true;
                                    return true;
                                  } else {
                                    return false; // Return false if verification fails
                                  }
                                },
                              );
                            }
                          },
                        );
                      }
                    },
                    style: FilledButton.styleFrom(
                      fixedSize: Size(Get.width, 56),
                    ),
                    child: authController.loginLoader.value
                        ? Center(
                            child: CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            'Login'.tr,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 17,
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
        ),
      ),
    );
  }
}
