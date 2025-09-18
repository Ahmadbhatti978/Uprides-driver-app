import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/features/authentication/view/upload_profile_pic.dart';
import 'package:bold_driver/features/splash/controller/splash_controller.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/colors.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../util/api/api_helper.dart';

class NewSignup extends StatelessWidget {
  const NewSignup({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.put(AuthenticationController());
    final splashController = Get.find<SplashController>();
    WidgetsBinding.instance.addPostFrameCallback((Duration timeStamp) async {
      // your code here
      authController.currentPosition.value = await getLastStoredLocation();
      authController.currentPosition.refresh();
    });
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.registerDriverLoader.value,
        ),
        body: Padding(
          padding: const EdgeInsets.only(
            top: 30,
            left: 24.0,
            right: 24.0,
            bottom: 30.0,
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Let’s get you started!'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
                const Gap(24),
                Obx(
                  () => TextFormField(
                    enabled: !authController.registerDriverLoader.value,
                    controller: authController.newSignupEmailController,
                    onChanged: (value) {
                      if (authController.isSignupEmailVerified.value) {
                        authController.isSignupEmailVerified.value = false;
                      }
                    },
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
                      suffixIcon: Obx(
                        () => Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: authController.isSignupEmailVerified.value
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Image.asset(verifiedIcon),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        if (authController
                                                .registerDriverLoader.value ||
                                            authController
                                                .emailVerifyLoader.value) {
                                        } else if (authController
                                            .newSignupEmailController
                                            .text
                                            .isEmpty) {
                                          showSnackBar(Get.context!,
                                              'Enter Email to verify');
                                        } else if (!authController
                                            .validateEmail(authController
                                                .newSignupEmailController
                                                .text)) {
                                          showSnackBar(Get.context!,
                                              'Please enter a valid email');
                                        } else {
                                          await authController
                                              .signupSendEmail()
                                              .then(
                                            (value) {
                                              if (value) {
                                                PinDialog.show(
                                                  showTimer: true,
                                                  resendTap: () async {
                                                    await authController
                                                        .signupSendEmail()
                                                        .then(
                                                      (value) {
                                                        if (value) {
                                                          showSnackBar(
                                                              Get.context!,
                                                              'Otp send');
                                                        }
                                                      },
                                                    );
                                                  },
                                                  isEmail: true,
                                                  title: authController
                                                      .newSignupEmailController
                                                      .text,
                                                  onConfirm: (otp) async {
                                                    if (otp.isEmpty ||
                                                        !RegExp(r'^[0-9]+$')
                                                            .hasMatch(otp)) {
                                                      print(
                                                          "Invalid input: $otp");
                                                      showSnackBar(
                                                          Get.context!,
                                                          'Please enter only numeric values.'
                                                              .tr);
                                                      return false; // Return false for invalid OTP
                                                    }

                                                    print("Valid input: $otp");

                                                    bool isVerified =
                                                        await authController
                                                            .signupVerifyEmail(
                                                      isLogin: false,
                                                      otp: otp,
                                                      token: authController
                                                          .emailAuthToken.value,
                                                    );

                                                    if (isVerified) {
                                                      Get.back();
                                                      return true; // OTP verified successfully
                                                    } else {
                                                      return false; // OTP verification failed
                                                    }
                                                  },
                                                );
                                              }
                                            },
                                          );
                                        }
                                      },
                                      child: authController
                                              .emailVerifyLoader.value
                                          ? CircularProgressIndicator(
                                              color: Colorx.primary,
                                            )
                                          : Text(
                                              'verify'.tr,
                                              style: TextStyle(
                                                color: Color(0xFF18C4B8),
                                                decorationColor:
                                                    Color(0xFF18C4B8),
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                decoration:
                                                    TextDecoration.underline,
                                                fontVariations: [
                                                  FontVariation('wght', 400.0),
                                                ],
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      hintText: 'Your email'.tr,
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
                Gap(12),
                Obx(
                  () => TextFormField(
                    enabled: !authController.registerDriverLoader.value,
                    readOnly: !authController.isSignupEmailVerified.value,
                    controller: authController.newSignupPhoneController,
                    onChanged: (value) {
                      if (authController.isSignupPhoneVerified.value) {
                        authController.isSignupPhoneVerified.value = false;
                      }
                    },
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      prefixIcon: Obx(
                        () => SizedBox(
                          width: 80,
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton2<Map<String, dynamic>>(
                              dropdownStyleData: DropdownStyleData(
                                width: Get.width / 1.5,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                ),
                              ),
                              dropdownSearchData: DropdownSearchData(
                                searchController:
                                    authController.countrySearchController,
                                searchInnerWidgetHeight: 50,
                                searchInnerWidget: Container(
                                  height: 50,
                                  padding: const EdgeInsets.only(
                                    top: 8,
                                    bottom: 4,
                                    right: 8,
                                    left: 8,
                                  ),
                                  child: TextFormField(
                                    expands: true,
                                    maxLines: null,
                                    controller:
                                        authController.countrySearchController,
                                    decoration: InputDecoration(
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 8,
                                      ),
                                      hintText: 'Search country...'.tr,
                                      hintStyle: const TextStyle(fontSize: 12),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ),
                                ),
                                searchMatchFn: (item, searchValue) {
                                  final country =
                                      item.value as Map<String, dynamic>;
                                  final countryName = country['label']
                                          ?.toString()
                                          .toLowerCase() ??
                                      '';
                                  final countryCode = country['phone']
                                          ?.toString()
                                          .toLowerCase() ??
                                      '';
                                  final search = searchValue.toLowerCase();
                                  return countryName.contains(search) ||
                                      countryCode.contains(search);
                                },
                              ),
                              isExpanded: true,
                              customButton: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: SizedBox(
                                      width: 35,
                                      height: 35,
                                      child: CachedNetworkImage(
                                        // Display the selected flag as the dropdown icon
                                        imageUrl:
                                            'https://flagcdn.com/w20/${countries.firstWhere(
                                                  (country) =>
                                                      country['phone'] ==
                                                      authController
                                                          .selectedPhoneCode
                                                          .value,
                                                  orElse: () => countries[
                                                      138], // Default country flag if none matches
                                                )['code']!.toLowerCase()}.png',
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  const Icon(Icons.keyboard_arrow_down_sharp)
                                ],
                              ),
                              items: countries.map((country) {
                                return DropdownMenuItem<Map<String, dynamic>>(
                                  value: country,
                                  child: Row(
                                    children: [
                                      // Image of the flag
                                      CachedNetworkImage(
                                        fit: BoxFit.contain,
                                        imageUrl:
                                            'https://flagcdn.com/w20/${country['code']!.toLowerCase()}.png',
                                        width: 32,
                                        height: 32,
                                        placeholder: (context, url) =>
                                            const CircularProgressIndicator(),
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
                                      ),
                                      const SizedBox(width: 10),
                                      // Country name and code
                                      Expanded(
                                        child: Text(
                                          '${country['label']} (+${country['phone']})',
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (Map<String, dynamic>? newValue) {
                                print(
                                    'selected number is ${newValue!['phone']}');
                                authController.selectedPhoneCode.value =
                                    newValue['phone'];
                                authController.selectedCountryCode.value =
                                    newValue['code'];
                                if (authController
                                    .isSignupPhoneVerified.value) {
                                  authController.isSignupPhoneVerified.value =
                                      false;
                                }
                              },
                              onMenuStateChange: (isOpen) {
                                // Clear search when dropdown opens
                                if (isOpen) {
                                  authController.countrySearchController
                                      .clear();
                                }
                              },
                            ),
                          ),
                        ),
                      ),
                      fillColor: !authController.isSignupEmailVerified.value
                          ? const Color.fromRGBO(243, 243, 243, 0.4)
                          : const Color.fromRGBO(243, 243, 243, 1),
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
                      suffixIcon: Obx(
                        () => Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: authController.isSignupPhoneVerified.value
                              ? SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Image.asset(verifiedIcon),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        if (!authController
                                            .isSignupEmailVerified.value) {
                                          showSnackBar(Get.context!,
                                              'Verify email first'.tr);
                                          return;
                                        }
                                        if (authController
                                                .registerDriverLoader.value ||
                                            authController
                                                .phoneVerifyLoader.value) {
                                        } else if (authController
                                            .newSignupPhoneController
                                            .text
                                            .isEmpty) {
                                          showSnackBar(Get.context!,
                                              'Please enter a phone number'.tr);
                                        } else if (!(await authController
                                            .validatePhone(
                                                '+${authController.selectedPhoneCode.value}${authController.newSignupPhoneController.text}',
                                                authController
                                                    .selectedCountryCode
                                                    .value))) {
                                          showSnackBar(
                                              Get.context!,
                                              'Please enter a valid phone number'
                                                  .tr);
                                        } else {
                                          await authController
                                              .signupSendPhone()
                                              .then(
                                            (value) {
                                              if (value) {
                                                PinDialog.show(
                                                  showTimer: true,
                                                  resendTap: () async {
                                                    await authController
                                                        .signupSendPhone()
                                                        .then(
                                                      (value) {
                                                        if (value) {
                                                          showSnackBar(
                                                              Get.context!,
                                                              'Otp send'.tr);
                                                        }
                                                      },
                                                    );
                                                  },
                                                  isEmail: false,
                                                  title:
                                                      '+${authController.selectedPhoneCode.value}-${authController.newSignupPhoneController.text}',
                                                  onConfirm: (otp) async {
                                                    if (otp.isEmpty ||
                                                        !RegExp(r'^[0-9]+$')
                                                            .hasMatch(otp)) {
                                                      print(
                                                          "Invalid input: $otp");
                                                      showSnackBar(
                                                          Get.context!,
                                                          'Please enter only numeric values.'
                                                              .tr);
                                                      return false; // Return false if OTP is invalid
                                                    }

                                                    print("Valid input: $otp");

                                                    bool isVerified = await authController
                                                        .signupVerifyPhone(
                                                            isPhoneChange:
                                                                false,
                                                            otp: otp,
                                                            phone:
                                                                '+${authController.selectedPhoneCode.value}${authController.newSignupPhoneController.text}',
                                                            token: authController
                                                                .phoneAuthToken
                                                                .value,
                                                            isSocial: false);

                                                    if (isVerified) {
                                                      Get.back();
                                                      return true; // Return true if OTP verification is successful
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
                                      child: authController
                                              .phoneVerifyLoader.value
                                          ? CircularProgressIndicator(
                                              color: Colorx.primary,
                                            )
                                          : Text(
                                              'verify'.tr,
                                              style: TextStyle(
                                                color: Color(0xFF18C4B8),
                                                decorationColor:
                                                    Color(0xFF18C4B8),
                                                fontSize: 14,
                                                fontFamily: 'Open',
                                                decoration:
                                                    TextDecoration.underline,
                                                fontVariations: [
                                                  FontVariation('wght', 400.0),
                                                ],
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      hintText: 'xxxx xxx xxxx',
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
                    enabled: !authController.registerDriverLoader.value,
                    readOnly: !authController.isSignupPhoneVerified.value ||
                        !authController.isSignupEmailVerified.value,
                    controller: authController.newSignupNameController,
                    decoration: InputDecoration(
                      fillColor: !authController.isSignupEmailVerified.value ||
                              !authController.isSignupPhoneVerified.value
                          ? const Color.fromRGBO(243, 243, 243, 0.4)
                          : const Color.fromRGBO(243, 243, 243, 1),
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
                      hintText: 'Your full name'.tr,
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
                    enabled: !authController.registerDriverLoader.value,
                    readOnly: !authController.isSignupPhoneVerified.value ||
                        !authController.isSignupEmailVerified.value,
                    controller:
                        authController.newSignupCreatePasswordController,
                    obscureText: authController.showPassword.value,
                    decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            authController.showPassword.value =
                                !authController.showPassword.value;
                          },
                          child: authController.showPassword.value == true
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
                      fillColor: !authController.isSignupEmailVerified.value ||
                              !authController.isSignupPhoneVerified.value
                          ? const Color.fromRGBO(243, 243, 243, 0.4)
                          : const Color.fromRGBO(243, 243, 243, 1),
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
                      hintText: 'Create password'.tr,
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
                    enabled: !authController.registerDriverLoader.value,
                    readOnly: !authController.isSignupPhoneVerified.value ||
                        !authController.isSignupEmailVerified.value,
                    controller:
                        authController.newSignupConfirmPasswordController,
                    obscureText: authController.showConfirmPassword.value,
                    decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            authController.showConfirmPassword.value =
                                !authController.showConfirmPassword.value;
                          },
                          child: authController.showConfirmPassword.value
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
                      fillColor: !authController.isSignupEmailVerified.value ||
                              !authController.isSignupPhoneVerified.value
                          ? const Color.fromRGBO(243, 243, 243, 0.4)
                          : const Color.fromRGBO(243, 243, 243, 1),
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
                      hintText: 'Confirm Password'.tr,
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
                const Gap(32),
                Obx(
                  () => Opacity(
                    opacity: authController.isSignupPhoneVerified.value &&
                            authController.isSignupEmailVerified.value
                        ? 1
                        : 0.5,
                    child: FilledButton(
                      onPressed: () async {
                        if (authController.isSignupPhoneVerified.value &&
                            authController.isSignupEmailVerified.value) {
                          if (authController.registerDriverLoader.value) {
                          } else if (authController
                              .newSignupNameController.text.isEmpty) {
                            showSnackBar(Get.context!, 'Enter full name'.tr);
                          } else if (authController
                              .newSignupCreatePasswordController.text.isEmpty) {
                            showSnackBar(
                                Get.context!, 'Enter create password'.tr);
                          } else if (authController
                              .newSignupConfirmPasswordController
                              .text
                              .isEmpty) {
                            showSnackBar(
                                Get.context!, 'Enter confirm password'.tr);
                          } else if (!(RegExp(
                                      r'^(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$')
                                  .hasMatch(authController
                                      .newSignupCreatePasswordController
                                      .text)) ||
                              !(RegExp(r'^(?=.*[A-Z])(?=.*\d)(?=.*[\W_]).{8,}$')
                                  .hasMatch(authController
                                      .newSignupConfirmPasswordController
                                      .text))) {
                            showSnackBar(
                                Get.context!,
                                'Password must be at least 8 characters long and include at least 1 uppercase letter, 1 number, and 1 special character.'
                                    .tr);
                          } else if (authController
                                  .newSignupCreatePasswordController.text !=
                              authController
                                  .newSignupConfirmPasswordController.text) {
                            showSnackBar(
                                Get.context!,
                                'Create password and confirm password dont match'
                                    .tr);
                          } else {
                            await authController
                                .newRegisterDriver(
                              fullName:
                                  authController.newSignupNameController.text,
                              languageCode: splashController
                                  .languageSelect.value.languageCode,
                              password: authController
                                  .newSignupCreatePasswordController.text,
                            )
                                .then(
                              (value) {
                                if (usePersona) {
                                  authController.isSignupPhoneVerified.value =
                                      false;
                                  authController.isSignupEmailVerified.value =
                                      false;
                                  authController.newSignupEmailController
                                      .clear();
                                  authController.newSignupPhoneController
                                      .clear();
                                  authController.newSignupNameController
                                      .clear();
                                  authController
                                      .newSignupCreatePasswordController
                                      .clear();
                                  authController
                                      .newSignupConfirmPasswordController
                                      .clear();
                                  authController.showPassword.value = true;
                                  authController.showConfirmPassword.value =
                                      true;
                                } else {
                                  if (value) {
                                    Get.offAll(() => const UploadProfilePic());
                                    authController.storageBox
                                        .write('onCameraScreen', true);
                                    authController.isSignupPhoneVerified.value =
                                        false;
                                    authController.isSignupEmailVerified.value =
                                        false;
                                    authController.newSignupEmailController
                                        .clear();
                                    authController.newSignupPhoneController
                                        .clear();
                                    authController.newSignupNameController
                                        .clear();
                                    authController
                                        .newSignupCreatePasswordController
                                        .clear();
                                    authController
                                        .newSignupConfirmPasswordController
                                        .clear();
                                    authController.showPassword.value = true;
                                    authController.showConfirmPassword.value =
                                        true;
                                  }
                                }
                              },
                            );
                          }
                        } else {
                          showSnackBar(
                              Get.context!, 'Verify phone and email first'.tr);
                        }
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Color.fromRGBO(24, 196, 184, 1),
                        fixedSize: Size(Get.width, 56),
                      ),
                      child: authController.registerDriverLoader.value
                          ? const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                          : Text(
                              'Sign up'.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontFamily: 'Open',
                                fontVariations: [
                                  FontVariation('wght', 600.0),
                                ],
                              ),
                            ),
                    ),
                  ),
                ),
                const Gap(20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
