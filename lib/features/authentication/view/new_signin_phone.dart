import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/util/api/api_helper.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/consts.dart';
import 'package:bold_driver/util/image_assets.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import 'new_forgotpassword.dart';

class NewSigninPhone extends StatelessWidget {
  const NewSigninPhone({super.key});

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
                    controller: authController.loginPhoneNumberController,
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
                                        fit: BoxFit.contain,
                                        // Display the selected flag as the dropdown icon
                                        imageUrl:
                                            'https://flagcdn.com/w20/${countries.firstWhere(
                                                  (country) =>
                                                      country['phone'] ==
                                                      authController
                                                          .selectedLoginPhoneCode
                                                          .value,
                                                  orElse: () => countries[
                                                      138], // Default country flag if none matches
                                                )['code']!.toLowerCase()}.png',
                                        errorWidget: (context, url, error) =>
                                            const Icon(Icons.error),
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
                                authController.selectedLoginPhoneCode.value =
                                    newValue['phone'];
                                authController.selectedLoginCountryCode.value =
                                    newValue['code'];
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
                      hintText: 'XXXXXXXXX',
                      hintStyle: TextStyle(
                        color: Color(0xFF777777),
                        fontSize: 14,
                        fontFamily: 'Open',
                        fontVariations: [
                          FontVariation('wght', 400.0),
                        ],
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
                    ),
                  ),
                ),
                const Gap(12),
                Obx(
                  () => TextFormField(
                    enabled: !authController.loginLoader.value,
                    controller: authController.loginPhonePasswordController,
                    obscureText: authController.loginPhonePassword.value,
                    decoration: InputDecoration(
                      suffixIcon: Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: GestureDetector(
                          onTap: () {
                            authController.loginPhonePassword.value =
                                !authController.loginPhonePassword.value;
                          },
                          child: authController.loginPhonePassword.value == true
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
                      authController.fromPhoneLoginPage.value = true;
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
                          .loginPhoneNumberController.text.isEmpty) {
                        showSnackBar(
                            Get.context!, 'Please enter a phone number');
                      }
                      if (authController
                          .loginPhonePasswordController.text.isEmpty) {
                        showSnackBar(Get.context!, 'Please enter password');
                      } else if (!(await authController.validatePhone(
                          '+${authController.selectedLoginPhoneCode.value}${authController.loginPhoneNumberController.text}',
                          authController.selectedLoginCountryCode.value))) {
                        showSnackBar(
                            Get.context!, 'Please enter a valid phone number');
                      } else {
                        await authController.loginSendPhone().then(
                          (value) {
                            if (value) {
                              PinDialog.show(
                                showTimer: true,
                                resendTap: () async {
                                  await authController.loginSendPhone().then(
                                    (value) {
                                      if (value) {
                                        showSnackBar(Get.context!, 'Otp send');
                                      }
                                    },
                                  );
                                },
                                isEmail: false,
                                title:
                                    '+${authController.selectedLoginPhoneCode.value}-${authController.loginPhoneNumberController.text}',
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
                                      await authController.loginVerifyPhone(
                                    phone:
                                        '+${authController.selectedLoginPhoneCode.value}${authController.loginPhoneNumberController.text}',
                                    otp: otp,
                                    token: authController.loginPhoneToken.value,
                                    isPhoneChange: false,
                                  );

                                  if (isVerified) {
                                    Get.back(closeOverlays: true);
                                    authController.loginPhoneNumberController
                                        .clear();
                                    authController.loginPhonePasswordController
                                        .clear();
                                    authController.loginPhonePassword.value =
                                        true;
                                    return true;
                                  } else {
                                    return false;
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
