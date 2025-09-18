import 'package:bold_driver/features/authentication/controller/authentication_controller.dart';
import 'package:bold_driver/features/authentication/view/dialog.dart';
import 'package:bold_driver/features/authentication/view/new_resetpassword.dart';
import 'package:bold_driver/util/appbar/screens_appbar.dart';
import 'package:bold_driver/util/utils.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../util/consts.dart';

class NewForgotpassword extends StatelessWidget {
  const NewForgotpassword({super.key});

  @override
  Widget build(BuildContext context) {
    final authController = Get.find<AuthenticationController>();
    return Obx(
      () => Scaffold(
        appBar: ScreensAppbar(
          title: '',
          gobackLoader: authController.forgotLoader.value,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 32,
              left: 16,
              right: 16,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Forgot your password?'.tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 29,
                    fontFamily: 'Red Hat Display',
                    fontVariations: [
                      FontVariation('wght', 500.0),
                    ],
                  ),
                ),
                const Gap(8),
                Text(
                  'Please enter your registered phone number & verify'.tr,
                  style: TextStyle(
                    color: Color(0xFF777777),
                    fontSize: 14,
                    fontFamily: 'Open',
                    fontVariations: [
                      FontVariation('wght', 400.0),
                    ],
                  ),
                ),
                const Gap(40),
                Obx(
                  () => TextFormField(
                    enabled: !authController.forgotLoader.value,
                    controller: authController.forgotPasswordController,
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
                                                          .selectedforgotPhoneCode
                                                          .value,
                                                  orElse: () => countries[
                                                      138], // Default country flag if none matches
                                                )['code']!.toLowerCase()}.png',
                                        placeholder: (context, url) =>
                                            const CircularProgressIndicator(),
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
                                authController.selectedforgotPhoneCode.value =
                                    newValue['phone'];
                                authController.selectedforgotCountryCode.value =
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
                      hintText: 'Enter your number'.tr,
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
                  () => FilledButton(
                    onPressed: () async {
                      if (authController.forgotLoader.value) {
                      } else {
                        await authController.forgotSendPassword().then(
                          (value) {
                            if (value) {
                              PinDialog.show(
                                showTimer: true,
                                resendTap: () async {
                                  await authController
                                      .forgotSendPassword()
                                      .then(
                                    (value) {
                                      if (value) {
                                        showSnackBar(Get.context!, 'Otp send');
                                      }
                                    },
                                  );
                                },
                                isEmail: false,
                                title:
                                    '+${authController.selectedforgotPhoneCode.value}-${authController.forgotPasswordController.text}',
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
                                      await authController.forgotVerifyEmail(
                                    phone:
                                        '+${authController.selectedforgotPhoneCode.value}${authController.forgotPasswordController.text}',
                                    otp: otp,
                                    token:
                                        authController.forgotEmailToken.value,
                                  );

                                  if (isVerified) {
                                    authController
                                        .newResetCreatePasswordController
                                        .clear();
                                    authController.newResetPassword.value =
                                        true;
                                    authController
                                        .newResetConfirmPasswordController
                                        .clear();
                                    authController
                                        .newResetConfirmPassword.value = true;
                                    Get.to(() => const NewResetpassword());
                                    return true; // Return true if verification is successful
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
                    child: authController.forgotLoader.value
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
                              fontFamily: 'Open',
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
      ),
    );
  }
}
