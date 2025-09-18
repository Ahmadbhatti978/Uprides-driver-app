import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../util/image_assets.dart';

class NewResetpassword extends StatelessWidget {
  const NewResetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.resetPasswordLoader.value,
        ),
        body: Padding(
          padding: EdgeInsets.only(
            top: 32,
            left: 16,
            right: 16,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reset password'.tr,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 32,
                  fontFamily: 'Red Hat Display',
                  fontVariations: [
                    FontVariation('wght', 500.0),
                  ],
                ),
              ),
              Gap(32),
              Obx(
                () => TextFormField(
                  enabled: !authController.resetPasswordLoader.value,
                  controller: authController.newResetCreatePasswordController,
                  obscureText: authController.newResetPassword.value,
                  decoration: InputDecoration(
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: GestureDetector(
                        onTap: () {
                          authController.newResetPassword.value =
                              !authController.newResetPassword.value;
                        },
                        child: authController.newResetPassword.value == true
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
                    hintText: 'Enter new password'.tr,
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
              Gap(32),
              Obx(
                () => TextFormField(
                  enabled: !authController.resetPasswordLoader.value,
                  controller: authController.newResetConfirmPasswordController,
                  obscureText: authController.newResetConfirmPassword.value,
                  decoration: InputDecoration(
                    suffixIcon: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: GestureDetector(
                        onTap: () {
                          authController.newResetConfirmPassword.value =
                              !authController.newResetConfirmPassword.value;
                        },
                        child:
                            authController.newResetConfirmPassword.value == true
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
                    hintText: 'Confirm new password'.tr,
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
              Gap(32),
              Obx(
                () => FilledButton(
                  onPressed: () async {
                    if (authController.resetPasswordLoader.value) {
                    } else if (authController
                        .newResetCreatePasswordController.text.isEmpty) {
                      showSnackBar(Get.context!, 'Enter create password');
                    } else if (authController
                        .newResetConfirmPasswordController.text.isEmpty) {
                      showSnackBar(Get.context!, 'Enter confirm password');
                    } else if (!(RegExp(
                                r'^(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$')
                            .hasMatch(authController
                                .newResetCreatePasswordController.text)) ||
                        !(RegExp(r'^(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$')
                            .hasMatch(authController
                                .newResetConfirmPasswordController.text))) {
                      showSnackBar(Get.context!,
                          'Password must be at least 8 characters long and include at least 1 uppercase letter, 1 number, and 1 special character.');
                    } else if (authController
                            .newResetCreatePasswordController.text !=
                        authController.newResetConfirmPasswordController.text) {
                      showSnackBar(Get.context!, 'Password do not match');
                    } else {
                      await authController.resetPassword().then(
                        (value) {
                          if (authController.fromPhoneLoginPage.value) {
                            Get.until((route) =>
                                Get.currentRoute == '/NewSigninPhone');
                          } else {
                            Get.until(
                                (route) => Get.currentRoute == '/NewSignin');
                          }
                        },
                      );
                    }
                  },
                  style: FilledButton.styleFrom(
                    fixedSize: Size(Get.width, 56),
                  ),
                  child: authController.resetPasswordLoader.value
                      ? Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Continue'.tr,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: 'Open Sans',
                            fontVariations: [
                              FontVariation('wght', 600.0),
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
